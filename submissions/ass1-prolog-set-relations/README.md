# Assignment 1 — Set & Relation Algebra in Prolog


## File
| File | What it does |
|------|--------------|
| `2020CS10390.pl` | A library of list-as-set operations and relational closures, hand-written in Prolog. |

## What it implements
- **Membership / structure:** `mem/2`, `dup/1` (detect duplicates), `del/3` (delete all
  occurrences), `remdups/2`.
- **Set algebra:** `subset/2`, `eqset/2`, `unionI/3`, `interI/3` (intersection),
  `diffI/3` (difference), `powerI/2` (powerset, via `mapcons/3` + `append/3`),
  `cartesianI/3` (cartesian product, via helper `cartesianH/3`).
- **Relational closures over a relation `R` and carrier set `S`:** `reflexive/3`,
  `symmetric/3`, `transitive/3`, and the combinators `reflexive_transitive/3` and
  `reflexive_symmetric_transitive/3`.

Cuts (`!`) are used to make the deterministic predicates commit.

## Run
```bash
swipl 2020CS10390.pl
?- unionI([1,2],[2,3],U).
```
