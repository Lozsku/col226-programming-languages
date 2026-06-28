# Assignment 6 — Compiler + SECD Machine


## File
| File | What it does |
|------|--------------|
| `tryocaml.ml` | A definitional **compiler** and **SECD abstract machine** for a small expression language. |

## What it implements
- **Source language** — `type exp = Num | Bl | V | Plus | Times | And | Or | Not | Eq | Gt
  | IfTE | Tuple | Proj | …` (integers, booleans, variables, arithmetic/boolean/relational
  operators, conditionals, tuples and projection, and function abstraction/application).
- **Opcodes** — `type opcode = LDN | LDB | LOOKUP | PLUS | TIMES | AND | OR | NOT | COND
  | MKCLOS | APP | RET | …`.
- **`compile : exp -> opcode list`** — translates an expression into a flat opcode list
  (post-order for binary ops, `COND` for `IfTE`, `MKCLOS`/`APP`/`RET` for closures).
- **`secd : stack -> env -> control -> dump -> answer`** — the **SECD machine** that
  executes the opcode list: a value stack, an environment (with closures `Clos(x, code, env)`),
  the control (remaining opcodes) and a dump for saving/restoring machine state across calls.

This is the classic "compile a functional expression language to an abstract stack machine
and run it" exercise.

## Run
```bash
ocaml tryocaml.ml
```
