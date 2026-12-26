---
name: Transport a multiplication defect up a projective bundle
does: Preserve a missing graded product as a direct summand while increasing variety dimension.
use_when: A desired adjoint bundle restricts correctly to a section and its coordinate ring admits a multiplicative splitting.
kind: construction
field: Algebraic geometry
status: proved
checked: CHECKED the quotient convention, determinant exponent and retraction of both multiplication maps.
source: https://arxiv.org/pdf/2612.39869v1 §3.1 (bundle construction) and §3.2 final diagram, pp. 10–12
found: 2026-12-26
---

## Statement

PROVED mechanism. Let $S$ be smooth projective over $\mathbb C$, $V=A\oplus W$ a vector bundle of rank $r$ with line summand $A$, $\pi:Y=\mathbb P_S(V)\to S$ parametrizing quotient lines, $H=\mathcal O_Y(1)$ and $D$ a line bundle on $S$. For integer $k\ge0$ put $L=H^k\otimes\pi^*D$ and $M=A^k\otimes D$. For each $m\ge1$ the cokernel of $\mathrm{Sym}^mH^0(S,M)\to H^0(S,M^m)$ is a direct summand of the corresponding cokernel for $(Y,L)$. For $L=K_Y\otimes H^{r+k}$ take $D=K_S\otimes\det V$.

## Why it works

CITED projective bundle formula. In $\pi_*L^m=\mathrm{Sym}^{km} V\otimes D^m$ the pure $A$ summand includes and projects multiplicatively in every degree. CHECKED. Both maps commute with multiplication, and projection after inclusion is identity even on cokernels. This is stronger than having a section alone.

For a base surface and target dimension $n$, take $r=n-1$, so the adjoint exponent $n+2$ always leaves $k=3$. The paper tunes $\det V$ by adding a summand obtained from a cyclic étale cover of degree $n-2$. Its pullback splits into translates, allowing positivity to be checked separately. The inherited defect is at least $5a^2-2(n+2)$ with $a$ a multiple of $n-2$ and $a\ge2(n-2)$ by Lemma 3.1.

## Limits

This is a cokernel statement. Ampleness, very ampleness and extension to other syzygy groups do not follow from splitting. I did not verify the auxiliary cover and slope estimates.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use on Wilson pressure. A split invariant subsector could transfer a counterexample but gives no upper bound on additional states.
- Adjoint syzygy bounds (2026-12-26) — ARGUED. Test a proposed dimension-dependent improvement by finding a section with a known defective product. A nonsplit quotient may lose the argument.
