---
name: From one support deficit to an irredundant cover bound
does: Promote a local variable-count deficit to the whole cover by restricting to missed faces.
use_when: The same obstruction applies after freezing variables but the witnessing subsystem is unknown.
kind: local-to-global
field: Extremal combinatorics
status: proved
checked: Codex checked the restriction induction and singleton and odd-dimensional edge cases.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000218-cube-essential-cover-size/cube-essential-cover-size.pdf (§2, pp. 2–3, Lemma 2.1 and proof of Theorem 1.1, using note 214)
found: 2026-12-22
---

## Statement

**PROVED** for affine equations in the source, crediting Saxton. Any irredundant cover of \(\{0,1\}^n\) by \(m\) real affine hyperplanes uses at most \(2m-2\) distinct variables. If every variable is used and \(n\ge1\), the least size is \(\lceil n/2\rceil+1\).

**CHECKED general form.** Let nonempty finite product spaces be covered by indexed predicates with specified coordinate supports. Suppose every nonempty covering subfamily after any coordinate restriction, including no restriction, has a nonempty subfamily \(J\) using at most \(a|J|-b\) free coordinates, with \(a,b>0\). Supports after restriction may be taken to be the original supports minus fixed coordinates. If the cover is irredundant and the premise holds for those supports, it admits an ordered partition into \(s\ge1\) blocks using at most \(am-sb\) coordinates in total.

## Why it works

**CITED.** The [sharpened Hall criterion](hall-coefficient.md) from note 214 at unit capacities implies the required deficit for a cube cover. Otherwise every \(k\) rows use at least \(2k-1\) variables, so the product of homogeneous parts has a square-free monomial of full degree. Lower-degree terms and Boolean reduction cannot cancel it. A constant true equation is itself a deficient row.

**CHECKED.** Start with no predicates. While the chosen subfamily is proper, take a point it misses by irredundancy. Freeze all its used coordinates at that point. The remaining predicates cover the entire face. Extract a new deficient block there. Its cost is measured only in *new* coordinates. Rechoose the missed point at every round. Summing proves the statement, even when the final face is a point.

Pair the variables, using a dummy zero if needed. Take equality within each pair and the total-sum equation with right side the number of pairs. If no pair is equal the sum holds. All pairs unequal witness necessity of the sum, and setting just one pair to zero-zero witnesses its equality.

## Limits

A redundant cover can include an arbitrary extra row. For nonlinear predicates the restriction may shrink the formal support by more than the frozen variables. Check the premise on the inherited supports. The algebraic input is imported from the companion note.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED.** No direct application. An irredundant family of local bad events covering every remaining configuration after freezing is much stronger than a small total probability.
- **Essential covers of larger grids (2026-12-22), ARGUED, open direction.** Check a local deficit with grid capacities under restriction first.
