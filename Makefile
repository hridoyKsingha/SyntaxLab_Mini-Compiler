CC = gcc
BISON = bison
FLEX = flex

CFLAGS = -Isrc/ast

PARSER = src/parser/parser.tab.c
LEXER = src/lexer/lex.yy.c
OUTPUT = src/parser/parser.exe

SOURCES = $(PARSER) $(LEXER) \
	  src/ast/ast.c \
	  src/symbol_table/symbol_table.c \
	  src/semantic/semantic.c \
	  src/codegen/codegen.c

all: $(OUTPUT)

$(PARSER): src/parser/parser.y
	$(BISON) -d -o $(PARSER) src/parser/parser.y

$(LEXER): src/lexer/lexer.l $(PARSER)
	$(FLEX) -o $(LEXER) src/lexer/lexer.l

$(OUTPUT): $(SOURCES)
	$(CC) $(CFLAGS) $(SOURCES) -o $(OUTPUT)

# Run all tests
test: test-valid test-errors
	@echo "All tests completed successfully."

# Valid program tests
test-valid: $(OUTPUT)
	@echo "========== AST TEST =========="
	@./$(OUTPUT) < tests/ast_test.txt
	@echo "========== CONTROL FLOW TEST =========="
	@./$(OUTPUT) < tests/control_flow_test.txt
	@echo "========== TAC TEST =========="
	@./$(OUTPUT) < tests/tac_test.txt
	@echo "========== MODULO TEST =========="
	@./$(OUTPUT) < tests/lexer_modulo_test.txt

# Expected error tests
test-errors: test-lexical test-syntax test-semantic test-scope test-types

test-lexical: $(OUTPUT)
	@echo "========== LEXICAL ERROR TEST =========="
	@./$(OUTPUT) < tests/lexical_error_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Lexical error test passed."; \
	else \
		echo "Lexical error test failed."; exit 1; \
	fi

test-syntax: $(OUTPUT)
	@echo "========== SYNTAX ERROR TEST =========="
	@./$(OUTPUT) < tests/syntax_error_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Syntax error test passed."; \
	else \
		echo "Syntax error test failed."; exit 1; \
	fi

test-semantic: $(OUTPUT)
	@echo "========== SEMANTIC ERROR TEST =========="
	@./$(OUTPUT) < tests/semantic_error_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Semantic error test passed."; \
	else \
		echo "Semantic error test failed."; exit 1; \
	fi
	@./$(OUTPUT) < tests/semantic_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Semantic test passed."; \
	else \
		echo "Semantic test failed."; exit 1; \
	fi

test-scope: $(OUTPUT)
	@echo "========== SCOPE TEST =========="
	@./$(OUTPUT) < tests/scope_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Scope test passed."; \
	else \
		echo "Scope test failed."; exit 1; \
	fi

test-types: $(OUTPUT)
	@echo "========== TYPE CHECKING TEST =========="
	@./$(OUTPUT) < tests/type_test.txt; \
	status=$$?; \
	if [ $$status -eq 1 ]; then \
		echo "Type checking test passed."; \
	else \
		echo "Type checking test failed."; exit 1; \
	fi

clean:
	rm -f $(PARSER) src/parser/parser.tab.h $(LEXER) $(OUTPUT)

.PHONY: all test test-valid test-errors test-lexical test-syntax test-semantic test-scope test-types clean
