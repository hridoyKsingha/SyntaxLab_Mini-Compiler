
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../ast/ast.h"
#include "../parser/parser.tab.h"

extern int lexical_errors;
extern YYLTYPE yylloc;

#define YY_USER_ACTION \
    do { \
        yylloc.first_line = yylineno; \
        yylloc.last_line = yylineno; \
    } while (0);
%}

%option noyywrap yylineno

%%

"int"       { return INT; }
"float"     { return FLOAT; }
"bool"      { return BOOL; }

"if"        { return IF; }
"else"      { return ELSE; }
"while"     { return WHILE; }
"print"     { return PRINT; }

"true"      { return TRUE; }
"false"     { return FALSE; }

"//"[^\r\n]* {
    /* Ignore single-line comments */
}

\/\*([^*]|\*+[^*/])*\*+\/ {
    /* Ignore block comments */
}

"=="        { return EQ; }
"!="        { return NE; }
">="        { return GE; }
"<="        { return LE; }

"&&"        { return AND; }
"||"        { return OR; }
"!"         { return NOT; }

[0-9]+\.[0-9]+ {
    yylval.text = strdup(yytext);
    return NUMBER;
}

[0-9]+ {
    yylval.text = strdup(yytext);
    return NUMBER;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.text = strdup(yytext);
    return IDENTIFIER;
}

"+"|"-"|"*"|"/"|"%" {
    return yytext[0];
}

">"|"<"|"="|"("|")"|"{"|"}"|";" {
    return yytext[0];
}

[ \t\r\n]+ {
    /* Ignore whitespace */
}

. {
    lexical_errors++;

    fprintf(stderr,
            "Lexical Error at line %d: invalid token '%s'\n",
            yylloc.first_line, yytext);

    return INVALID;
}

%%
