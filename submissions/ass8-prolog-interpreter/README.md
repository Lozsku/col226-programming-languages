# Assignment 8 — Full Prolog Interpreter in OCaml

Gradescope submission id `249587975` (24 Apr 2024) — the capstone assignment.

## Files (`249587975/Ass8/`)
| File | Role |
|------|------|
| `Lexer.mll` | `ocamllex` lexer for Prolog source. |
| `Parser.mly` | `ocamlyacc` grammar producing the clause/term AST. |
| `Syntax_tree.ml` | AST types (terms, clauses, programs, goals) and substitutions. |
| `main.ml` | Driver: parses a program file, checks/normalises it, and runs the interactive `?-` query loop. |
| `makefile` | Builds the interpreter (`ocamllex` → `ocamlyacc` → `ocamlc` → link `unix`). |
| `test.pl` | Sample Prolog program/facts to load. |

## What it implements
A working **Prolog interpreter**: it parses a program of facts and rules, then resolves
queries using

- **Most-general unification** (with occurs-check) and **substitution composition**,
- **SLD resolution with backtracking** over the clause database,
- built-in **arithmetic / comparison** and the **cut** (`!`), and
- an interactive **`?-` REPL** that prints solutions and lets the user ask for more.

## Build & run
```bash
cd 249587975/Ass8 && make
./main test.pl
?- your_query(X).
```
