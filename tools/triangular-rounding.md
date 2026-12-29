---
name: Rounding by overlap with zero auxiliary means
does: Extracts a sign vector in triangular coordinates while keeping auxiliary coordinates zero in the convex hull.
use_when: A compact path law has large overlaps with coordinate shifts and constraints are convex.
kind: construction
field: Discrepancy theory
status: proved
checked: CHECKED by Codex — verified bit mass, interval length and the order of preserved constraints.
source: https://hexagonmath.org/2612.09639v1 §4, triangular rounding lemma
found: 2026-12-28
---

## Statement

PROVED. Let $(u,z,y)\in\mathbb R^n\times\mathbb R^n\times\mathbb R^d$ have a compactly supported mean-zero density $P$. Suppose $d_{\rm TV}(P,P+5(e_i,0,0))\le1/5$ for each $i$ and $\|Nu+z\|_\infty\le1/4$ on the support for strictly lower triangular $N$. The convex hull of the support contains $(u_*,0,0)$ with $(I+N)u_*\in\{-1,1\}^n$.

## Why it works

Split in descending index order. For each coordinate adjoin a bit with densities half the maximum and half the minimum of the two translates by $\pm5/2$. The sum preserves mass and mean. Monotonicity and mass preservation contract TV, and the split commutes with translations. CHECKED. Each minimum bit has probability at least $(1-1/5)/2=2/5$. Undo splits in ascending order by returning mass to a permitted preimage, dividing the minimum bit freely. Unprocessed bits keep their marginals. Only the current mean changes, over a closed interval of length at least $5(2/5)=2$ within $[-5/2,5/2]$. For current mean $m$, $m_i=0$ and $|(Nm)_i|\le1/4$ since remaining shifts leave that row and $z$ fixed. The targets $-(Nm)_i\pm1$ have outside gaps at most $7/4$ and middle gap 2. One is reachable. Later moves preserve it. The returned law is absolutely continuous relative to the original and its mean is the witness.

## Limits

Produces a convex-hull witness. Nonconvex support constraints need separate work. The proof uses density overlap jointly with the auxiliary variables. Marginal overlaps alone do not suffice.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Rounding a mean of gauge matrices need not preserve group membership.
- Komlós discrepancy problem (2026-12-28) — PROVED as a step in §4. The source uses $s=(I+N)u$, $z=q-Nu$, $y=x_0$ with small independent noise $q$ and the confined path law. The separate order-selection argument was only partially checked.
