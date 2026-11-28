# SyntaxLab - Mini Compiler



A Web-Based Mini Programming Language Compiler Using C, Flex, Bison, and Python Flask.



![Language](https://img.shields.io/badge/Language-C-blue)

![Lexer](https://img.shields.io/badge/Lexer-Flex-orange)

![Parser](https://img.shields.io/badge/Parser-Bison-green)

![Backend](https://img.shields.io/badge/Backend-Flask-lightgrey)

![Status](https://img.shields.io/badge/Status-Development-yellow)



## Project Overview



SyntaxLab is a web-based mini compiler developed as an individual Compiler Construction Lab project.



It accepts source code written in a simple custom programming language and performs lexical analysis, syntax analysis, semantic analysis, Abstract Syntax Tree (AST) construction, symbol table management, and Three Address Code (TAC) generation.



The project combines a compiler written in C using Flex and Bison with a Python Flask backend and a web-based frontend.



## Features

## Application Preview

The following screenshot demonstrates the SyntaxLab web interface and its compilation results, including AST, Three Address Code, Symbol Table, and Semantic Analysis.

![SyntaxLab Compiler Demo](docs/screenshots/syntaxlab-demo.png)




## Compiler Architecture

SyntaxLab follows a multi-stage compiler architecture:

```mermaid
flowchart TD
    A["Source Code"] --> B["Lexical Analysis - Flex"]
    B --> C["Syntax Analysis - Bison"]
    C --> D["Abstract Syntax Tree"]
    D --> E["Symbol Table"]
    D --> F["Semantic Analysis"]
    E --> F
    F --> G["Three Address Code"]
    G --> H["Compiler Output"]
```




\- Lexical analysis using Flex.

\- Syntax analysis using Bison.

\- Abstract Syntax Tree (AST) construction.

\- Symbol Table with variable types and scope tracking.

\- Semantic analysis and type checking.

\- Detection of lexical, syntax, and semantic errors.

\- Error reporting with line numbers.

\- Three Address Code (TAC) generation.

\- Arithmetic, relational, and logical expressions.

\- If-else statements and while loops.

\- Browser-based frontend.

\- Python Flask backend.



## Technologies Used



| Technology | Purpose |

|---|---|

| C | Compiler implementation |

| Flex | Lexical analysis |

| Bison | Syntax analysis |

| Python | Backend |

| Flask | Web server and API |

| HTML | Frontend structure |

| CSS | Frontend styling |

| JavaScript | Frontend interaction |

| GCC | C compilation |

| GNU Make | Build automation |

| Git \& GitHub | Version control |



## Project Structure



```text

SyntaxLab/

├── backend/

│   ├── app.py

│   └── requirements.txt

├── frontend/

│   ├── index.html

│   ├── style.css

│   └── script.js

├── src/

│   ├── ast/

│   ├── codegen/

│   ├── lexer/

│   ├── parser/

│   ├── semantic/

│   └── symbol\_table/

├── tests/

│   ├── ast\_test.txt

│   ├── control\_flow\_test.txt

│   ├── lexer\_modulo\_test.txt

│   ├── lexical\_error\_test.txt

│   ├── scope\_test.txt

│   ├── semantic\_error\_test.txt

│   ├── semantic\_test.txt

│   ├── syntax\_error\_test.txt

│   ├── tac\_test.txt

│   └── type\_test.txt

├── examples/

├── docs/

├── Makefile

└── README.md


