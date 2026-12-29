---
name: Eliminating a congruence by movable affine sections
does: Represents weighted fibers over a finite ring by one positive measure on origins independent of the target residue.
use_when: Free parameters include affine directions that solve a large-modulus constraint at every basepoint of a plane.
kind: algebraic
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — reversed the map on marked pairs and summed the mass for composite as well as prime moduli. The construction of enough planes is separate.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf §6, selected planes and flags, and §9, Affine-plane sections
found: 2026-12-27
---

## Statement

PROVED. Write $R=\mathbb Z/M$, $M\ge2$, $b:R^v\times R^d\to R^m$ polynomial, $l=m+d$. At $(x,r)$ select a set $\mathcal V(x,r)$ of $v\times l$ matrices over $R$. Each selected $V$ obeys the formal identity
$$b(x+V(s,h),r+h)=b(x,r)+s$$
for $m$ variables $s$ and $d$ variables $h$. Require $V$ to remain selected at all the translated points. For an integer $J$ set $W(x,r)=M^{J-vl}|\mathcal V(x,r)|$. For every $B\in R^m,r\in R^d$ and test $F:R^v\to\mathbb C$,
$$\mathbb E_x M^m1_{b(x,r)=B} W(x,r)F(x)
=M^{m-v-vl+J}\sum_{a:b(a,0)=0}\sum_{V\in\mathcal V(a,0)}F(a+V(B,r)).$$
The right measure has mass $\mathbb E_xW(x,r)$ independent of $B,r$. Thus any supplied upper bound for this mean survives the elimination.

## Why it works

CHECKED. Expand $W$ **before** projecting onto $x$. The inverse map on pairs is $(x,V)\mapsto (x-V(B,r),V)$ by taking $(-B,-r)$ in the identity. Forward translation recovers both entries. Multiplicity handles collisions. Take $F=1$ and average over $B$ to recover the mass. No division by a matrix entry occurs.

PROVED. The manuscript tests regularity at every reduced basepoint of a candidate plane, lifts selected directions and combines the prime-power data. This makes the same origin available before the target is fixed. A representative-independent payoff can then be averaged before fixing an origin.

## Limits

A section at a single point is insufficient. For $b(x)=x$ with no $r$, selecting the identity only at $x=0$ destroys target independence. Nonempty planes, control of their count and legitimacy of changing integer representatives in a lifted test all need separate arguments.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Try translating center-valued seam variables along linear solutions of parity constraints. First compare weights for two target fluxes. A Wilson weight that changes under this translation leaves a target-dependent payoff, and parity alone also occurs for U(1). Untested for a blocked representation.
- Polynomial Szemerédi bounds (2026-12-27) · ARGUED · Look for coefficientwise planes in a return parameterization before imposing a common progression modulus. A rank failure at any translated residue invalidates the selection. Open.
