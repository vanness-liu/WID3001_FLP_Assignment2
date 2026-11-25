# WID3001 FLP – Assignment 2: Logic Programming

Prolog family database. Deliverables: `family.pl` and a PDF report (max 10 pages). Use SWI-Prolog 10.0+.

## Contract

- **Section 3 ID: `23005021` (odd)**, so the new children `x_23005021` and `y_23005021` are children of `edward` and `sophie`.
- Argument order: `parent(Parent, Child)`, `wife(Wife, Husband)` (includes past wives).
- Don't rename predicates or atoms without telling the group.
- Edit only your own section of `family.pl`. The exception is C's new-children facts, which go next to the existing facts so SWI-Prolog doesn't warn.
- Test with a local `scratch*.pl` until A pushes facts (git-ignored).
- Before pushing: `swipl -q -g "consult(family), halt."` must print nothing.

## Who does what

| | Code | Query explanations |
|---|---|---|
| **A** | Facts for the 12 people; rules 1–2 (`husband`, `person`) | `[family]`, `husband(H, diana)`, `person(elizabeth)` |
| **B** | Rules 3–5 (`mother`, `father`, `sibling`, `brother`) | `mother(M, william)`, `father(F, harry)`, `sibling(william, harry, P)`, `sibling(william, william, P)`, `brother(X, Y)`, `sibling(x_23005021, louise, P)`, `sibling(y_23005021, james, P)` |
| **C** | Rule 6 (`ancestor`); add the new children; fix all warnings and tell A when clean | `ancestor(george, william)`, `sibling(x_23005021, william, P)`, `sibling(y_23005021, harry, P)`, `ancestor(elizabeth, x_23005021)`, `person(x_23005021)` |

Report sections:

- **A:** cover page (names, IDs, ID used, odd/even), introduction and family tree, facts, `husband`/`person`, final screenshots, contribution table, PDF assembly.
- **B:** `mother`, `father`, `sibling`, `brother`.
- **C:** `ancestor`, the new children and why those parents, testing section (SWI-Prolog version and a clean load).

## Order

1. Everyone works in parallel. B and C use scratch facts until A pushes.
2. C adds the new children, fixes warnings and tells A it's clean.
3. A takes all screenshots in one session, in the PDF's query order, with history numbers removed.
4. Everyone writes their explanations. A builds the PDF, everyone proofreads, then submit once to Spectrum.
