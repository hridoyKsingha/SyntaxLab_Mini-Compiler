
#include <stdio.h>
#include <string.h>
#include "semantic.h"
#include "../symbol_table/symbol_table.h"

static int errors = 0;

static int is_numeric(const char *type)
{
    return strcmp(type, "int") == 0 ||
           strcmp(type, "float") == 0;
}

void semantic_declare(
    const char *name,
    const char *type,
    int line_declared)
{
    if (!symbol_table_insert(name, type, line_declared)) {
        printf("Semantic Error at line %d: "
               "Variable '%s' already declared!\n",
               line_declared, name);
        errors++;
    }
}

void semantic_check_identifier(
    const char *name,
    int line)
{
    if (symbol_table_lookup(name) == NULL) {
        printf("Semantic Error at line %d: "
               "Undeclared variable '%s'!\n",
               line, name);
        errors++;
    }
}

static const char *expression_type(ASTNode *node, int line)
{
    if (node == NULL)
        return "error";

    switch (node->type) {

        case AST_NUMBER:
            return strchr(node->value, '.') ? "float" : "int";

        case AST_BOOLEAN:
            return "bool";

        case AST_IDENTIFIER:
        {
            Symbol *symbol = symbol_table_lookup(node->value);
            return symbol ? symbol->type : "error";
        }

        case AST_UNARY:
        {
            const char *type = expression_type(node->left, line);

            if (strcmp(type, "error") == 0)
                return "error";

            if (strcmp(node->value, "!") == 0 &&
                strcmp(type, "bool") == 0)
                return "bool";

            printf("Semantic Error at line %d: "
                   "Invalid operand for '%s'!\n",
                   line, node->value);
            errors++;

            return "error";
        }

        case AST_BINARY:
        {
            const char *left = expression_type(node->left, line);
            const char *right = expression_type(node->right, line);
            const char *op = node->value;

            if (strcmp(left, "error") == 0 ||
                strcmp(right, "error") == 0)
                return "error";

            if (strcmp(op, "&&") == 0 ||
                strcmp(op, "||") == 0) {

                if (strcmp(left, "bool") == 0 &&
                    strcmp(right, "bool") == 0)
                    return "bool";
            }
            else if (strcmp(op, "%") == 0) {

                if (strcmp(left, "int") == 0 &&
                    strcmp(right, "int") == 0)
                    return "int";
            }
            else if (strcmp(op, "+") == 0 ||
                     strcmp(op, "-") == 0 ||
                     strcmp(op, "*") == 0 ||
                     strcmp(op, "/") == 0) {

                if (is_numeric(left) && is_numeric(right)) {
                    if (strcmp(left, "float") == 0 ||
                        strcmp(right, "float") == 0)
                        return "float";

                    return "int";
                }
            }
            else if (strcmp(op, "==") == 0 ||
                     strcmp(op, "!=") == 0) {

                if ((is_numeric(left) && is_numeric(right)) ||
                    (strcmp(left, "bool") == 0 &&
                     strcmp(right, "bool") == 0))
                    return "bool";
            }
            else if (strcmp(op, ">") == 0 ||
                     strcmp(op, "<") == 0 ||
                     strcmp(op, ">=") == 0 ||
                     strcmp(op, "<=") == 0) {

                if (is_numeric(left) && is_numeric(right))
                    return "bool";
            }

            printf("Semantic Error at line %d: "
                   "Invalid operand types for '%s'!\n",
                   line, op);
            errors++;

            return "error";
        }

        default:
            return "error";
    }
}

void semantic_check_assignment(
    const char *name,
    const char *declared_type,
    ASTNode *expression,
    int line)
{
    const char *actual_type = expression_type(expression, line);

    if (strcmp(actual_type, "error") == 0)
        return;

    if (strcmp(declared_type, actual_type) == 0 ||
        (strcmp(declared_type, "float") == 0 &&
         strcmp(actual_type, "int") == 0))
        return;

    printf("Semantic Error at line %d: "
           "Type mismatch for variable '%s'! "
           "Expected %s, got %s.\n",
           line, name, declared_type, actual_type);

    errors++;
}

void semantic_check_variable_assignment(
    const char *name,
    ASTNode *expression,
    int line)
{
    Symbol *symbol = symbol_table_lookup(name);

    if (symbol == NULL) {
        printf("Semantic Error at line %d: "
               "Undeclared variable '%s'!\n",
               line, name);
        errors++;
        return;
    }

    semantic_check_assignment(
        name, symbol->type, expression, line
    );
}

void semantic_check_condition(
    ASTNode *condition,
    int line)
{
    const char *type = expression_type(condition, line);

    if (strcmp(type, "error") == 0)
        return;

    if (strcmp(type, "bool") != 0) {
        printf("Semantic Error at line %d: "
               "Condition must be bool, got %s!\n",
               line, type);
        errors++;
    }
}

int semantic_error_count(void)
{
    return errors;
}
