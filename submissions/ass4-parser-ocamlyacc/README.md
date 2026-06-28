# Assignment 4 — Parser with `ocamlyacc`


## Contents
| Item | What it is |
|------|------------|
| `Assign4.pdf` | The **problem statement**: write a lexer + `ocamlyacc` parser for the "object language" (a Prolog-like logic-programming subset) that produces an OCaml AST. |
| `col226_ass4/` | My parser workspace (lexer + parser + AST + driver + makefile, with a `me/` iteration and zipped snapshots). See `col226_ass4/README.md` for a detailed file-by-file breakdown. |
| `lab4-demo/` | The Gradescope submission of this assignment (id `236402262`, 4 Mar 2024): `Lexer.mll`, `Parser.mly`, `Syntax_tree.ml`, `main.ml`, makefile, `test.pl`, plus compiled artefacts. |

## What it does
Builds the front end of a Prolog-like language:

- **`Lexer.mll`** — tokenises variables (uppercase-initial), atoms/constants
  (lowercase-initial or `"quoted"`), integers, operators, brackets, `:-`, `.`, `,`, `;`,
  and the cut `!`.
- **`Parser.mly`** — an `ocamlyacc` grammar (with precedence) parsing a **program** = list
  of clauses; each clause is a **fact** (`head .`) or **rule** (`head :- body .`). Handles
  compound terms `f(t1,…,tk)`, arithmetic, comparison/equality atoms, the cut, and Prolog
  list syntax `[]` / `[H | T]`. Start symbols `prolog_start` (program) and `prolog_end` (goal).
- **`Syntax_tree.ml`** — the AST types and a `string_of_program` pretty-printer.
- **`main.ml`** — reads a `.pl` file, runs the lexer into the parser, and prints the AST.

> Note: an Assignment-5 exercise that used to sit inside `col226_ass4/ass_5_col226/` has
> been relocated to `../ass5-terms-signatures-unification/`.

## Build & run
```bash
cd col226_ass4 && make
./main test.pl
```
