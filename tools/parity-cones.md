---
name: Parity-indexed cones for two-step matrix recursions
does: Prove positivity of a scalar polynomial despite negative entries in its intermediate matrix coefficients.
use_when: Nonnegative matrix multipliers surround a signed core and the locations of negative coefficients alternate with degree.
kind: computation-to-proof
field: Intersection theory
status: proved
checked: Cone elimination, parity propagation and Newton criterion by Codex (hand check)
source: https://hexagonmath.org/2612.09514v1 §§2, 5–6, equations (5)–(9)
found: 2026-12-29
---

## Statement

PROVED implication. For integers $h\ge2$ let $L_h$ be a polynomial-linear matrix functional preserving coefficientwise nonnegativity. For $h\ge4$ require $L_h(A)=L_{h-2}(P_h A Q_h)$ for polynomial matrices $P_h,Q_h$ with nonnegative coefficients in $y$. For $r=0,1$ define cones $C_r(h)$ of constant matrices as the entrywise nonnegative orthant plus the ray through $G_r(h)$. Suppose

1. $[y^d]A\in C_{d\bmod2}(h)$ for every $d$ at the starting height.
2. At every intervening $j\ge4$, $[y^k] (P_jG_r(j)Q_j)\in C_{(r+k)\bmod2}(j-2)$ for both $r$ and every $k$.
3. $L_j(G_r(j))$ has nonnegative coefficients at $j=2,3$ for both $r$.

Then $L_h(A)$ is coefficientwise nonnegative.

## Why it works

CHECKED. Decompose each coefficient separately. Nonnegative parts stay nonnegative. A degree-$d$ ray contributes to degree $d+k$ in precisely the required cone. Iterate until height 2 or 3.

PROVED implementation. The paper uses $P_h=U_{h-1}U_h$, $Q_h=V_hV_{h-1}$. Negative positions of $G$ have value $-40h$, positive positions $(2h-1)D_i$. CHECKED. Membership of $M$ requires $M_i\ge0$ wherever $G_i\ge0$ and
$$40hM_i+(2h-1)D_i M_j\ge0\qquad(G_i>0,\ G_j<0).$$
These are sufficient by choosing the least ray weight $\max(0,\max_{G_j<0}-M_j/(40h))$, using zero for no negatives. Clear positive denominators and shift the height to a nonnegative integer. For a degree bound $b$, nonnegative forward differences of orders 0 through $b$ at zero suffice by Newton's formula.

## Limits

Degree bounds and base cases need proofs. Positive values at sample heights are insufficient. CITED the source reports arithmetic formalization only. Its Witten recursions, cone tables and companion were not replayed.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, open. On a representation expansion try two adjacent blocking steps with rays indexed by parity of the number of half-integral spins. Look first for a forced negative output on a dual functional nonnegative on the proposed cone. Check closure against arbitrarily large spins. No such closed Wilson recurrence has been obtained.
- General spin-order descendant balancing (2026-12-29), ARGUED, untested. Search for the smallest set of exceptional directions after differentiation and test it at the two bottom heights first.
