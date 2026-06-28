# col226_ass4 — Assignment 4: Parser for a Prolog-like language


This is the workspace for **Assignment 4** (`../../Assign4.pdf`): build, in
OCaml, a lexer + `ocamlyacc` parser that reads a Prolog-like "object language"
and produces an OCaml AST.

## Top-level pipeline

| File | Role |
|------|------|
| `Lexer.mll` | `ocamllex` lexer. Tokens: variables (uppercase-initial), constants/atoms (lowercase-initial identifiers or `"quoted strings"`), integers, operators `= > < \= \| + - * /`, brackets `( ) [ ]`, `:-`, `.`, `,`, `;`, and the cut `!`. |
| `Parser.mly` | `ocamlyacc` grammar with precedence/associativity. Parses a **program** = list of clauses; each clause is a **fact** (`head .`) or **rule** (`head :- body .`). Handles compound terms `f(t1,...,tk)`, arithmetic (lowered to `Node("plus"/"minus"/"times"/"divs", ...)`), comparison/equality atoms (`eqs`, `neq`, `lst`, `gst`), the cut (`cutting`), and Prolog list syntax `[]` / `[H \| T]` (lowered to `Node("_empty_list", [])` / `Node("_list", ...)`). Two start symbols: `prolog_start` (program) and `prolog_end` (goal). |
| `Syntax_tree.ml` | AST types: `term` (`V`/`Num`/`Node`), `elementary` (atom `A`), `head`, `body`, `section_p` (clause: `F` fact / `R` rule), `program`, `goal`, `substitution`. Plus `string_of_program`, a pretty-printer used to dump parser output. |
| `main.ml` | Opens the `.pl` file named in `argv.(1)`, runs `Lexer.token` into `Parser.prolog_start`, and prints the AST with `string_of_program`. |
| `makefile` | Builds `main`: `ocamlc` AST, `ocamlyacc` parser, `ocamllex` lexer, then link. `make clean` removes generated files. |
| `test.pl` | Sample program (rules, facts, lists, arithmetic, `;` disjunction) for the parser. |

## Sub-folders (my experiments / iterations)

| Folder | What it is |
|--------|-----------|
| `me/` | A parallel iteration of the same pipeline. Renames `Syntax_tree.ml` → `Ast.ml` (clause type is `clause`/`atom` instead of `section_p`/`elementary`); includes compiled artefacts (`.cmo`, `.cmi`, `main`). |
| `ass_5_col226/` | _(Moved out.)_ This was an **Assignment 5** exercise that previously lived inside this folder. It has been relocated to `../../ass5-terms-signatures-unification/ass_5_col226/` so each assignment lives under its own `assN-*` folder. |
| `ass_col226.zip`, `ass_4.zip` | Zipped snapshots of the lexer/parser/AST pipeline at different times (inspect with `unzip -l`). |

## Build & run

```bash
make
./main test.pl     # prints the parsed AST
make clean
```

> A more advanced version of this assignment that **executes** programs
> (unification + resolution + backtracking + interactive REPL) lives in
> `../249587975/Ass8/`.
