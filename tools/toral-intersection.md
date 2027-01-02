---
name: Descent of inner directions by toral intersection
does: Descend existence of a nonzero semisimple inner derivation even if its grading is only geometric.
use_when: A grading appears over the algebraic closure and there may be no rational grading or rational regular point.
kind: algebraic
field: Modular Lie algebras
status: proved
checked: Codex checked the differential, conjugation and kernel argument, and the characteristic-five degree arithmetic.
source: https://arxiv.org/pdf/2612.35936v1 §4 Lemma 6 pp. 8–10 and §5 Melikian case
found: 2026-12-26
---

## Statement

PROVED. Let $L$ be a finite-dimensional Lie algebra over a perfect field $F$, $k=\bar F$. Suppose $P=L\otimes_F k$ has a $\mathbb Z$-grading such that multiplication by $i$ on $P_i$ defines a nonzero inner derivation. Then some $x\in L$ has $\operatorname{ad}_L x\ne0$ diagonalizable over $k$.

## Why it works

Let $G$ be the descended identity component of the reduced geometric automorphism group. CITED. Over a perfect field this descent is available, a maximal torus defined over $F$ exists, and geometric maximal tori are conjugate. The grading gives a cocharacter acting by $t^i$, with differential the degree operator. Thus some maximal torus has Lie algebra meeting $\operatorname{ad}P$ nontrivially.

CHECKED. Conjugation respects inner derivations, so the same holds for the geometric extension of an $F$-torus $T$ maximal geometrically. Descend the intersection as the kernel of $(b,c)\mapsto b-c$ on $\operatorname{Lie}T\oplus\operatorname{ad}L$. Scalar extension is exact and faithful. A nonzero element acts diagonally on geometric weight spaces. In the characteristic-five example $3$ times the Euler element gives the shifts $-12,0,12$, hence $-2,0,2$ as required.

## Limits

The descended vector need not be the original one. A nontrivial cocharacter with only weights divisible by the characteristic has zero differential. No equality between the Lie algebra of the reduced group and all derivations is used. I did not check the classification, forms or filtration results used for the other cases.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No gap use seen. Existence of a toral direction gives no lower bound on transverse energy and is compatible with flat directions.
