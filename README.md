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


SyntaxLab provides the following compiler capabilities:

- **Lexical Analysis:** Tokenization using Flex.
- **Syntax Analysis:** Grammar validation using Bison.
- **Abstract Syntax Tree:** Structured representation of source programs.
- **Symbol Table:** Variable tracking with data types and scope information.
- **Semantic Analysis:** Variable declaration and type checking.
- **Error Detection:** Lexical, syntax, and semantic error reporting.
- **Intermediate Code Generation:** Three Address Code (TAC).
- **Control Flow:** Conditional statements and while loops.
- **Web Interface:** Browser-based source code editor and compilation results.
- **Backend Integration:** Compiler execution through Python Flask.



## Application Preview

SyntaxLab provides a browser-based interface for compiling source code and inspecting compiler results. The following screenshots demonstrate its compilation workflow and error detection capabilities.

<table>
  <tr>
    <td align="center">
      <strong>Successful Compilation</strong><br><br>
      <img src="docs/screenshots/syntaxlab-demo.png" alt="SyntaxLab Successful Compilation" width="100%"><br>
      <sub>AST, TAC, Symbol Table and successful semantic analysis.</sub>
    </td>
    <td align="center">
      <strong>Semantic Error Detection</strong><br><br>
      <img src="docs/screenshots/semantic-error.png" alt="SyntaxLab Semantic Error" width="100%"><br>
      <sub>Detection of undeclared variables and semantic errors.</sub>
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>Syntax Error Detection</strong><br><br>
      <img src="docs/screenshots/syntax-error.png" alt="SyntaxLab Syntax Error" width="100%"><br>
      <sub>Detection and reporting of invalid syntax.</sub>
    </td>
    <td align="center">
      <strong>Lexical Error Detection</strong><br><br>
      <img src="docs/screenshots/lexical-error.png" alt="SyntaxLab Lexical Error" width="100%"><br>
      <sub>Identification of invalid lexical tokens.</sub>
    </td>
  </tr>
</table>





## Compiler Architecture

SyntaxLab follows a multi-stage compiler architecture that transforms source code into an intermediate representation through lexical, syntactic, and semantic analysis.

### Compilation Workflow

```mermaid
flowchart TD
    A["Source Code"] --> B["Lexical Analysis<br/>Flex"]
    B --> C["Syntax Analysis<br/>Bison"]
    C --> D["Abstract Syntax Tree (AST)"]
    D --> E["Symbol Table"]
    D --> F["Semantic Analysis"]
    E --> F
    F --> G["Three Address Code (TAC)"]
    G --> H["Compiler Output"]

    B -.-> I["Lexical Errors"]
    C -.-> J["Syntax Errors"]
    F -.-> K["Semantic Errors"]
```

### Compiler Components

| Component | Responsibility |
|---|---|
| Lexer | Converts source code into tokens using Flex |
| Parser | Validates grammar using Bison |
| AST | Represents the structure of the source program |
| Symbol Table | Tracks variables, data types, and scopes |
| Semantic Analyzer | Checks declarations, types, and semantic rules |
| Code Generator | Produces Three Address Code (TAC) |
| Backend | Connects the compiler with the web interface using Flask |
| Frontend | Provides a browser-based coding and compilation interface |




## Supported Language Syntax

SyntaxLab supports a simple custom programming language with basic programming constructs.

### 1. Data Types and Variable Declaration

```c
int age = 20;
float price = 10.5;
bool isValid = true;
```

### 2. Arithmetic Operations

```c
int a = 10;
int b = 5;

int sum = a + b;
int difference = a - b;
int product = a * b;
int quotient = a / b;
int remainder = a % b;
```

### 3. Relational and Logical Expressions

```c
bool result = 10 >= 5;
bool check = 10 == 10;
bool condition = true && false;
bool status = true || false;
bool opposite = !false;
```

### 4. Print Statement

```c
int age = 20;
print(age);
print(age + 5);
```

### 5. Conditional Statements

```c
int age = 20;

if (age >= 18) {
    print(age);
} else {
    print(0);
}
```

### 6. While Loop

```c
int count = 0;

while (count < 5) {
    print(count);
    count = count + 1;
}
```


## Installation & Setup

Follow these steps to set up and run SyntaxLab on your local machine.

### Prerequisites

Make sure the following tools are installed:

- GCC compiler
- Flex
- Bison
- GNU Make
- Python 3
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/hridoyKsingha/SyntaxLab_Mini-Compiler.git
cd SyntaxLab_Mini-Compiler
```

### 2. Build the Compiler

Open the MSYS2 UCRT64 terminal in the project directory and run:

```bash
make
```

### 3. Run Compiler Tests

```bash
make test
```

### 4. Install Backend Dependencies

Open PowerShell in the project directory and run:

```powershell
python -m pip install -r backend/requirements.txt
```

### 5. Start the Flask Backend

```powershell
python backend/app.py
```

### 6. Open the Web Application

Open your browser and visit:

```text
http://127.0.0.1:5000
```

You can now write source code, compile it, and inspect the compiler results through the SyntaxLab web interface.

### Build and Test Commands

| Command | Description |
|---|---|
| `make` | Build the compiler |
| `make test` | Run the complete test suite |
| `make test-valid` | Run valid program tests |
| `make test-errors` | Run error detection tests |
| `make clean` | Remove generated build files |



## Backend API Documentation

SyntaxLab uses a Python Flask backend to communicate between the web interface and the compiler executable.

### API Endpoint

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Serves the web application |
| POST | `/compile` | Compiles the submitted source code |

### Compile API

**Endpoint:** `/compile`

**Method:** `POST`

**Content-Type:** `application/json`

#### Request Example

```json
{
  "code": "int age = 20;\nprint(age);"
}
```

#### Response Fields

| Field | Description |
|---|---|
| `output` | Compiler output and analysis results |
| `error` | Error information, if available |
| `return_code` | Compiler process exit code |

The compilation output may include AST information, Three Address Code, Symbol Table entries, and compiler error reports.

## Testing & Error Handling

SyntaxLab includes an automated test suite to verify compiler functionality and error detection.

### Test Coverage

| Test File | Testing Purpose |
|---|---|
| `ast_test.txt` | AST construction |
| `control_flow_test.txt` | If-else and while statements |
| `lexer_modulo_test.txt` | Modulo operator |
| `lexical_error_test.txt` | Invalid token detection |
| `scope_test.txt` | Variable scope handling |
| `semantic_error_test.txt` | Semantic error detection |
| `semantic_test.txt` | Semantic analysis |
| `syntax_error_test.txt` | Syntax error detection |
| `tac_test.txt` | Three Address Code generation |
| `type_test.txt` | Data type checking |

### Running the Test Suite

Run the following command in the MSYS2 UCRT64 terminal:

```bash
make test
```

### Error Detection

SyntaxLab performs multiple levels of error checking:

- **Lexical Errors:** Detects invalid tokens.
- **Syntax Errors:** Detects invalid program structures.
- **Semantic Errors:** Detects undeclared variables, redeclarations, and type-related issues.

Compiler errors are reported with line information where available.



## Technologies Used

SyntaxLab is built using the following technologies and development tools.

| Technology | Purpose |
|---|---|
| C | Core compiler implementation |
| Flex | Lexical analysis and tokenization |
| Bison | Syntax analysis and parsing |
| Python | Backend application |
| Flask | Web server and REST API |
| HTML5 | Frontend structure |
| CSS3 | Frontend styling |
| JavaScript | Frontend interaction |
| GCC | C source code compilation |
| GNU Make | Build automation and testing |
| Git | Version control |
| GitHub | Source code hosting |

## Project Structure

The project is organized into separate modules to keep the compiler implementation modular and maintainable.

```text
SyntaxLab/
│
├── backend/
│   ├── app.py
│   └── requirements.txt
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── script.js
│
├── src/
│   ├── ast/
│   ├── codegen/
│   ├── lexer/
│   ├── parser/
│   ├── semantic/
│   └── symbol_table/
│
├── tests/
│   ├── ast_test.txt
│   ├── control_flow_test.txt
│   ├── lexer_modulo_test.txt
│   ├── lexical_error_test.txt
│   ├── scope_test.txt
│   ├── semantic_error_test.txt
│   ├── semantic_test.txt
│   ├── syntax_error_test.txt
│   ├── tac_test.txt
│   └── type_test.txt
│
├── examples/
│
├── docs/
│   └── screenshots/
│       ├── syntaxlab-demo.png
│       ├── semantic-error.png
│       ├── syntax-error.png
│       └── lexical-error.png
│
├── Makefile
├── README.md
└── .gitignore
```

### Directory Responsibilities

| Directory | Description |
|---|---|
| `backend/` | Flask backend and API |
| `frontend/` | Browser-based user interface |
| `src/ast/` | Abstract Syntax Tree implementation |
| `src/lexer/` | Flex lexer source |
| `src/parser/` | Bison parser source |
| `src/semantic/` | Semantic analysis |
| `src/symbol_table/` | Symbol table management |
| `src/codegen/` | Three Address Code generation |
| `tests/` | Compiler test cases |
| `examples/` | Example source programs |
| `docs/` | Project documentation and screenshots |


## Future Improvements

Potential enhancements for future versions include:

- Enhanced compiler error messages and recovery.
- Additional programming language constructs.
- Improved AST visualization.
- More advanced optimization techniques.
- Expanded automated test coverage.
- Online deployment and public demo.

## Project Status

SyntaxLab is an academic Compiler Construction Lab project. Its core compiler pipeline, web interface, Flask backend, and automated test suite have been implemented.

## Author

**Hridoy Kumar Singha**

Department of Computer Science and Engineering  
Metropolitan University, Sylhet, Bangladesh

**Project:** SyntaxLab — Mini Compiler

**GitHub:** [@hridoyKsingha](https://github.com/hridoyKsingha)

**LinkedIn:** [Hridoy Kumar Singha](https://www.linkedin.com/in/hridoy-kumar-singha/)



## Course Instructor & Project Evaluation Faculty

**Mahbuba Akther Liza**

Lecturer  
Department of Computer Science and Engineering  
Metropolitan University, Sylhet, Bangladesh

**LinkedIn:** [Mahbuba Akther Liza](https://www.linkedin.com/in/mahbuba-akther-liza-770229289/)

---

If you find this project useful, consider giving the repository a star!

---

If you find this project useful, consider giving the repository a star!

---

If you find this project useful, consider giving the repository a star!

---

If you find this project useful, consider giving the repository a star!
