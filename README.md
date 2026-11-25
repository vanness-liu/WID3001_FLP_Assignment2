# WID3001 FLP – Assignment 2: Logic Programming

Universiti Malaya · WID3001 · Semester 1, 2026/2027

A Prolog family database of the British royal family, with derived rules, extended with two children that carry a group member's Student ID.

## Group

| Role | Name | Student ID | Owns in `family.pl` |
|------|------|------------|---------------------|
| Person A | _TBD_ | _TBD_ | Section 1: facts |
| Person B | _TBD_ | _TBD_ | Section 2: rules |
| Person C | _TBD_ | _TBD_ | Section 3: extended database |

**Student ID used for Section 3: `23005021`**. Its last digit is **1 (odd)**, so the new children `x_23005021` and `y_23005021` are children of **edward** and **sophie**.

## Requirements

- SWI-Prolog **10.0 or later**.
- `family.pl` must load with **no warnings**. Code that produces warnings is marked down.
- Deliverables: `family.pl` and a PDF report (max 10 pages), submitted once per group to Spectrum.

## Working on `family.pl`

The file is split into commented sections, one per owner. **Edit only inside your own section** so merges don't conflict.

```
% ===== SECTION 1: FACTS (Person A) =====
% ===== SECTION 2: RULES (Person B) =====
% ===== SECTION 3: EXTENDED DATABASE (Person C) =====
```

The `:- discontiguous male/1, female/1, parent/2.` directive at the top is needed: sections 1 and 3 both add clauses to those predicates, and without it SWI-Prolog warns that the clauses are not together.

Check your work before pushing:

```sh
swipl -q -g "consult(family), halt."   # should print nothing
```

## 1) Database (Person A)

| Atom | Person |
|------|--------|
| `william` | Prince William of Wales |
| `harry` | Prince Henry of Wales |
| `charles` | The Prince Charles, Prince of Wales |
| `diana` | Diana, Princess of Wales |
| `camilla` | Camilla, Duchess of Cornwall |
| `george` | George VI of the United Kingdom |
| `elizabeth` | Elizabeth II, HM The Queen |
| `philip` | Prince Philip, Duke of Edinburgh |
| `edward` | The Prince Edward, Earl of Wessex |
| `sophie` | Sophie, Countess of Wessex |
| `louise` | Princess Louise of Wessex |
| `james` | Prince James of Wessex |

Use **ground facts only**:

- `male(X)`: X is a man.
- `female(X)`: X is a woman.
- `parent(P, C)`: P is a parent of C. For example, `parent(diana, william)`, **not** the other way round.
- `wife(W, H)`: W is (or was) the wife of H.

## 2) Rules (Person B)

1. `husband(Man, Woman)`: derived from the database. **Do not** list husbands as facts.
2. `person(P)`: P is either male or female.
3. `mother(Mother, Child)` and `father(Father, Child)`.
4. `sibling(Sibling1, Sibling2, Parent)`: the two siblings share `Parent`. A person is **not** their own sibling.
5. `brother(Brother, Person)`.
6. `ancestor(Predecessor, Successor)`: there is a bloodline from Predecessor to Successor.

## 3) Extend the database (Person C)

- Add two children: `x_23005021` and `y_23005021`.
- Add a gender fact for each (genders are our choice).
- Add **both** parent facts for each child: `edward` and `sophie`.

## 4) Report (PDF)

Run these exact queries in **one continuous SWI-Prolog session**, in this order:

```prolog
?- [family].
?- husband(H, diana).
?- mother(M, william).
?- father(F, harry).
?- person(elizabeth).
?- sibling(william, harry, P).
?- sibling(william, william, P).
?- brother(X, Y).
?- ancestor(george, william).
?- sibling(x_23005021, louise, P).
?- sibling(y_23005021, james, P).
?- sibling(x_23005021, william, P).
?- sibling(y_23005021, harry, P).
?- ancestor(elizabeth, x_23005021).
?- person(x_23005021).
```

Report checklist:

- [ ] **Cover page**: names and Student IDs of all members. State that `23005021` was used for Section 3 and that its last digit is odd.
- [ ] **Screenshots** of every query above, in order, from one continuous session. Consecutive queries may share a screenshot.
- [ ] Remove the query history number shown before the `?-` prompt before taking screenshots (see the Week 7 note).
- [ ] **Explanation**: 1–2 sentences under each query.
- [ ] PDF, **max 10 pages**, submitted with `family.pl`.
