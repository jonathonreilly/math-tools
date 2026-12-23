---
name: Complement monomials in a complete intersection
does: All derivative matrices of a squarefree form appear as multiplication by one fixed power.
use_when: A graded algebra must have a prescribed Hilbert series while a map encodes integral ranks.
kind: construction
field: Commutative algebra
status: proved
checked: Basis, nilpotence and complementary indexing by Codex (hand check)
source: https://hexagonmath.org/2612.05789v1 §9, Theorem 9.1, pp. 39–41
found: 2026-12-22
---

## Statement

PROVED. Let $P$ be a nonempty sum of distinct squarefree monomials of even degree $D>0$ in $n_0$ variables, all coefficients one. Take $d>n_0,\ n=d+D$. With $t_S=\prod_{i\in S}t_i$, form
$$A=\mathbb Z[t_1,\dots,t_n,z]/(t_i^2,\ z^d-\sum_{U\in\mathrm{supp}P}t_{[n]\setminus U}).$$
This graded complete intersection is free with series $(1+x)^n\sum_{i<d,\ i\ge0}x^i$. For $0\le j\le D$, multiplication $A_j\to A_{j+2d-1}$ by $z^{2d-1}$ has, up to zero rows and columns and ordering, entry one at $(J,I)$ exactly when $|I|=j,|J|=D-j$, $I,J$ are disjoint and their union supports a term.

## Why it works

CHECKED. Monic relations leave basis $t_Iz^b$ with $b<d$. The sum defining $z^d$ has a common padding variable, so $z^{2d}=0$. Positive $z$ inputs die. Each surviving $U\supset I$ gives $z^{d-1}t_{[n]\setminus(U\setminus I)}$, so read the output by its missing set.

## Limits

Padding ensures nilpotence. The map records integral minors, while the Hilbert series alone cannot see them. I did not check the separate smoothability argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The nilpotent power has no evident positive-transfer interpretation.
- Lefschetz properties of complete intersections (2026-12-22) — ARGUED. Test characteristic dependence at this special linear form. Generic forms require a separate argument.
