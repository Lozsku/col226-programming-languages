# COL226 — Programming Languages

This is my coursework for **COL226 (Programming Languages)** at IIT Delhi, Semester II
2023–24. I'm Somisetty Harsha Vardhan (2020CS10390), and this folder is where I've kept
everything I built for the course, organised assignment by assignment.

## What this course was about

COL226 walks you through building the actual pieces of a programming language by hand. We
started with Prolog to get used to thinking in terms of relations and logic, and then spent
the rest of the term writing, in OCaml, the components of a real language implementation:
a lexer, a parser, a representation of terms and types, an abstract machine that runs
compiled code, and finally a complete Prolog interpreter of our own.

Doing it in this order made the whole pipeline click for me — by the end I could see how raw
text becomes tokens, tokens become a syntax tree, and a syntax tree gets evaluated or
resolved.

## What I built (assignment by assignment)

Everything lives under `submissions/`, one folder per assignment:

| # | Folder | What I built |
|---|--------|--------------|
| 1 | `ass1-prolog-set-relations/` | A set/relation algebra library in Prolog (membership, union/intersection/difference, powerset, cartesian product, and reflexive/symmetric/transitive closures). |
| 2 | `ass2-prolog-type-checker/` | A `hastype/3` type checker in Prolog for a small `intT`/`boolT` expression language. |
| 3 | `ass3-lexer-ocamllex/` | A lexer written in `ocamllex` that turns source text into a token stream. |
| 4 | `ass4-parser-ocamlyacc/` | A parser written in `ocamlyacc` for a Prolog-like language, producing an OCaml AST. |
| 5 | `ass5-terms-signatures-unification/` | Terms over a signature: signature validation and well-formed-tree checking in OCaml. |
| 6 | `ass6-compiler-stack-machine/` | A compiler from a small expression language to opcodes, plus a SECD abstract machine that runs them (with closures). |
| 8 | `ass8-prolog-interpreter/` | A full Prolog interpreter in OCaml: lexer + parser + unification + SLD resolution with backtracking and cut, driven by a `?-` REPL. |

Each assignment folder has its own README with the problem, my approach, and how to build
and run it.

## What I learned

- **Logic programming (Prolog):** relations, recursion, unification, backtracking, and cut.
- **Lexing & parsing:** writing grammars, `ocamllex` and `ocamlyacc`, precedence and
  associativity, and building an AST.
- **Type systems:** expressing typing rules as a relation and checking expressions against a
  context.
- **Abstract machines:** compiling an expression language to opcodes and executing them on a
  SECD machine with environments and closures.
- **Putting it together:** writing my own Prolog interpreter end to end — this was the part I
  enjoyed most because every earlier assignment fed into it.
- **OCaml** as a language for all of this: algebraic data types, pattern matching, and
  building small tools with `make`.

## Tech stack
OCaml, `ocamllex`, `ocamlyacc`, the `unix` library (for the A8 REPL), and SWI-Prolog
(A1/A2). The OCaml folders build with their bundled `makefile` (`make`); Prolog files load
with `swipl <file>.pl`.
