# Assignment 5 — Terms, Signatures & Well-Formed Trees


## Contents
| Item | What it is |
|------|------------|
| `ass_5_col226/` | OCaml source (`main.ml`) for the assignment — relocated here from the A4 workspace. |
| `harass5.zip` | My submission bundle: `que1.ml`, `que2.ml`, `que35_8.ml`, `que4.ml` (the per-question solutions). |
| `238752296/` | My Gradescope submission (id `238752296`, 13 Mar 2024): `ass5.ml` + compiled artefacts + `metadata.yml`. |
| `238752296.zip` | Zipped copy of that submission. |

## What it implements
Working with **terms over a signature** (the algebraic-terms assignment):

- **`check_sig`** — validate a signature `(symbol * arity) list`: every symbol non-empty,
  arities non-negative, and no duplicate symbols.
- **`wftree`** (well-formed tree) — check that a `type tree = V of string | C of {node; children}`
  respects the signature (each constructor node has exactly the arity declared for its symbol).
- The fuller per-question files (`que1..que4`, `ass5.ml`) build on this with the term
  data type and the related operations required by the assignment.

## Run
```bash
cd ass_5_col226 && ocaml main.ml      # prints the test results
# or inspect the submission bundle:
unzip -l harass5.zip
```
