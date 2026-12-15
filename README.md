# CS361: Programming languages and implementation
This repository contains all SML and Prolog code form lecture slides. Each language has a source file and a test file.

## Repository structure
```
CS361-ClassWork
|-- SML
|   |-- SlidesCode.sml
|   |-- tests.sml
|-- PROLOG
|   |-- SlidesCode.pl
|   |-- tests.pl
|-- README.md. 
```

## Running tests cases
**SML:**
```
sml < tests.sml
```
**Prolog:**
```
swipl -q -g run_tests -t halt tests.pl
```
*Both test files load their corresponding source file

## Topics covered
**Standard ML:**
- Functions and variable
- Recursion
- listshigher 
- order functions
- Datatypes
- Binary trees

**Prolog:**
- Facts, rules, and horn clauses
- Family relationships 
- logical queries
- Recursion, factorial, fibonacci, and GCD
- List operations
- Bubble sort
