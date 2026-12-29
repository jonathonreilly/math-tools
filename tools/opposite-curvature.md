---
name: Cancelling curved differentials on matched modes
does: Replaces a strict kernel constraint by a sequence of lifting equations using two opposite formal parameters.
use_when: A pair of odd operators squares to the same translation operator and its first correction need not square to zero.
kind: construction
field: Homotopical field theory
status: proved
checked: CHECKED by Codex the matched-mode differential and the obstruction recursion only. Local equivalence claims are sketches.
source: https://arxiv.org/pdf/2612.41012v1 Eqs. (7)–(9), p. 3 and end matter on Observations 2–3, pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED** at the linear level. Let $A,\widetilde A$ be graded vector spaces over a characteristic-zero field and $t$ an even formal variable. Suppose odd formal endomorphisms $D(t)=d+tb+t^2e_2+\cdots$ and $\widetilde D(t)$ satisfy $D(t)^2=tP$ and $\widetilde D(t)^2=t\widetilde P$, for even $P,\widetilde P$. On a subspace $B$ of the graded tensor product preserved by each factor's coefficients, assume $P\otimes1=1\otimes\widetilde P$. Then
$$\mathcal D=D(t)\otimes1+1\otimes\widetilde D(-t)$$
is a differential on $B[[t]]$. Writing $\mathcal D=\sum t^j d_j$, a partial solution $\sum_{i<n}t^ix_i$ closed modulo $t^n$ lifts through order $n$ iff $\sum_{j=1}^n d_j x_{n-j}$ vanishes in $H(B,d_0)$.

## Why it works

**CHECKED.** The graded tensor sign cancels the mixed products. The remaining square is $t(P\otimes1-1\otimes\widetilde P)$. Applying $\mathcal D$ to the first error shows its order-$n$ coefficient is $d_0$-closed. A lift changes this coefficient by $d_0x_n$. In particular $d_1=b\otimes1-1\otimes\widetilde b$ need only send $x_0$ to an exact vector, and $d_1^2$ can be offset by $d_0d_2+d_2d_0$. This keeps the higher corrections in a local formal description.

## Limits

A nonzero unmatched curvature survives. The first obstruction alone is insufficient. Convergence at a numerical $t$, compatibility with interactions and preservation under local equivalence do not follow just from this calculation. The paper sketches further results and refers elsewhere for details.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct mass-gap use. Matching translations on two copies gives formal cancellation even for free abelian fields. It supplies neither positivity after taking cohomology nor a quantitative energy estimate.
