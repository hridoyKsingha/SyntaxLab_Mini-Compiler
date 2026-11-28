
%{
#include <stdio.h>
#include <stdlib.h>
#include "ast.h"
#include "../semantic/semantic.h"
#include "../symbol_table/symbol_table.h"
#include "../codegen/codegen.h"

extern int yylineno;

int lexical_errors = 0;
int syntax_errors = 0;
ASTNode *syntax_tree = NULL;

int yylex(void);
void yyerror(const char *s);
%}

%locations

%union {
    char *text;
    ASTNode *node;
}

%token INT FLOAT BOOL TRUE FALSE
%token IF ELSE WHILE PRINT
%token INVALID

%token <text> NUMBER IDENTIFIER
%token EQ NE GE LE AND OR NOT

%type <node> program statement_list statement block
%type <node> expression logical_expression logical_term
%type <node> unary_expression relational_expression
%type <node> arithmetic_expression term factor

%type <text> relational_operator

%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE

%%

program:
    statement_list
    {
        syntax_tree = $1;
    }
    ;

statement_list:
    %empty
    {
        $$ = NULL;
    }
    | statement_list statement
    {
        $$ = ast_append($1, $2);
    }
    | statement_list error ';'
    {
        yyerrok;
        $$ = $1;
    }
    ;

statement:
    INT IDENTIFIER '=' expression ';'
    {
        $$ = ast_declaration("int", $2, $4);
        semantic_check_assignment($2, "int", $4, @1.first_line);
        semantic_declare($2, "int", @1.first_line);
        free($2);
    }
    | FLOAT IDENTIFIER '=' expression ';'
    {
        $$ = ast_declaration("float", $2, $4);
        semantic_check_assignment($2, "float", $4, @1.first_line);
        semantic_declare($2, "float", @1.first_line);
        free($2);
    }
    | BOOL IDENTIFIER '=' expression ';'
    {
        $$ = ast_declaration("bool", $2, $4);
        semantic_check_assignment($2, "bool", $4, @1.first_line);
        semantic_declare($2, "bool", @1.first_line);
        free($2);
    }
    | IDENTIFIER '=' expression ';'
    {
        $$ = ast_assignment($1, $3);
        semantic_check_variable_assignment($1, $3, @1.first_line);
        free($1);
    }
    | PRINT expression ';'
    {
        $$ = ast_print_statement($2);
    }
    | IF '(' expression ')' statement %prec LOWER_THAN_ELSE
    {
        semantic_check_condition($3, @3.first_line);
        $$ = ast_if($3, $5, NULL);
    }
    | IF '(' expression ')' statement ELSE statement
    {
        semantic_check_condition($3, @3.first_line);
        $$ = ast_if($3, $5, $7);
    }
    | WHILE '(' expression ')' statement
    {
        semantic_check_condition($3, @3.first_line);
        $$ = ast_while($3, $5);
    }
    | block
    {
        $$ = $1;
    }
    ;

block:
    '{'
    {
        symbol_table_enter_scope();
    }
    statement_list
    '}'
    {
        symbol_table_exit_scope();
        $$ = ast_block($3);
    }
    ;

expression:
    logical_expression
    {
        $$ = $1;
    }
    ;

logical_expression:
    logical_expression OR logical_term
    {
        $$ = ast_binary("||", $1, $3);
    }
    | logical_term
    {
        $$ = $1;
    }
    ;

logical_term:
    logical_term AND unary_expression
    {
        $$ = ast_binary("&&", $1, $3);
    }
    | unary_expression
    {
        $$ = $1;
    }
    ;

unary_expression:
    NOT unary_expression
    {
        $$ = ast_unary("!", $2);
    }
    | relational_expression
    {
        $$ = $1;
    }
    ;

relational_expression:
    arithmetic_expression relational_operator arithmetic_expression
    {
        $$ = ast_binary($2, $1, $3);
    }
    | arithmetic_expression
    {
        $$ = $1;
    }
    ;

relational_operator:
    EQ { $$ = "=="; }
    | NE { $$ = "!="; }
    | GE { $$ = ">="; }
    | LE { $$ = "<="; }
    | '>' { $$ = ">"; }
    | '<' { $$ = "<"; }
    ;

arithmetic_expression:
    arithmetic_expression '+' term
    {
        $$ = ast_binary("+", $1, $3);
    }
    | arithmetic_expression '-' term
    {
        $$ = ast_binary("-", $1, $3);
    }
    | term
    {
        $$ = $1;
    }
    ;

term:
    term '*' factor
    {
        $$ = ast_binary("*", $1, $3);
    }
    | term '/' factor
    {
        $$ = ast_binary("/", $1, $3);
    }
    | term '%' factor
    {
        $$ = ast_binary("%", $1, $3);
    }
    | factor
    {
        $$ = $1;
    }
    ;

factor:
    NUMBER
    {
        $$ = ast_number($1);
        free($1);
    }
    | IDENTIFIER
    {
        semantic_check_identifier($1, @1.first_line);
        $$ = ast_identifier($1);
        free($1);
    }
    | TRUE
    {
        $$ = ast_boolean("true");
    }
    | FALSE
    {
        $$ = ast_boolean("false");
    }
    | '(' expression ')'
    {
        $$ = $2;
    }
    ;

%%

void yyerror(const char *s)
{
    syntax_errors++;

    fprintf(stderr, "Syntax Error at line %d: %s\n",
            yylloc.first_line, s);
}

int main(void)
{
    printf("SyntaxLab Parser Started\n");

    int parse_status = yyparse();
    int semantic_errors = semantic_error_count();

    if (parse_status != 0 ||
        syntax_errors > 0 ||
        lexical_errors > 0 ||
        semantic_errors > 0) {

        printf("\nCompilation Failed!\n");
        printf("Lexical Errors: %d\n", lexical_errors);
        printf("Syntax Errors: %d\n", syntax_errors);
        printf("Semantic Errors: %d\n", semantic_errors);

        return 1;
    }

    printf("\n========== ABSTRACT SYNTAX TREE ==========\n");
    ast_print(syntax_tree);
    printf("==========================================\n");

    codegen_generate(syntax_tree);
    symbol_table_print();

    printf("\nSemantic Errors: 0\n");
    printf("Compilation Successful!\n");

    return 0;
}
