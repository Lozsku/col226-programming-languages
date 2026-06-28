# Assignment 2 — `hastype/3` Type Checker in Prolog


## Files
| File | What it does |
|------|--------------|
| `ass.pl` | The type checker (working copy). |
| `ass_2/2020CS10390.pl` | The submitted copy of the same type checker. |
| `test.txt` | 16 `hastype(...)` test queries exercising the checker. |

## What it implements
A static **type checker** for a small expression language with types `intT` and `boolT`.
The core relation is:

```prolog
hastype(Gamma, Expr, Type)
```

where `Gamma` is a typing context (a list of `(Var, Type)` pairs). Rules cover integer and
boolean literals, variable lookup in the context, arithmetic operators (`+`, `-`, `*`, …
typed `intT × intT → intT`), and boolean/relational operators (`intT × intT → boolT`,
`boolT × boolT → boolT`), so the relation derives the type of a well-typed expression and
fails on ill-typed ones.

## Run
```bash
swipl ass.pl
?- hastype([(a,intT),(b,boolT)], a + 1, T).
```
