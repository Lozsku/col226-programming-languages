# Assignment 3 — Lexer with `ocamllex`


## Files
| File | What it does |
|------|--------------|
| `harsha.mll` | The `ocamllex` lexer specification. Defines character classes (lowercase letters, digits, `_`, quotes, brackets, whitespace) and tokenises the source into identifiers, keywords (`if`/`then`/`else`/…), integers, operators (`+ - : ...`), and reports `error` on bad input. |
| `A3.txt` | The expected-output / oracle for the lexer — the token stream produced for the sample input (e.g. `identifier`, `ifthen`, `keyword then`, `int:4`, `op: +`, `error`, …). |
| `lab3-demo/` | The Gradescope submission of this assignment (id `230657986`, 14 Feb 2024). Contains `harsha.ml` — the `ocamllex`-generated lexer compiled from `harsha.mll` — plus compiled artefacts and `metadata.yml`. |

## What it does
This is the **lexical-analysis** assignment: write a tokenizer in `ocamllex` for the
course's object language. `harsha.mll` is the hand-written spec; `ocamllex` generates
`harsha.ml` (seen in `lab3-demo/`) from it; `A3.txt` records the reference token stream.

## Build & run
```bash
ocamllex harsha.mll        # generates harsha.ml
# then compile/drive the generated lexer over an input file
```
