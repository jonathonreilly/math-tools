---
name: Counting large scores near a low-dimensional span
does: Limit the number of large scores on a cluster of Gram vectors by the dimension of its approximating space.
use_when: A log determinant inequality holds on every subset but the global determinant is too large.
kind: counting
field: Spectral rounding
status: proved
checked: Projection residual, scalar inversion and constant by Codex
source: https://hexagonmath.org/2612.07877v1 §3, How the determinant bounds local density, cluster lemma
found: 2026-12-26
---

## Statement

PROVED for clustered chord endpoints. In the following dimension form, each item has two unit vectors in a real Hilbert space and a real score $z_i$. For each subfamily $F$ let $K_F$ be the Gram matrix of its $2|F|$ vectors and assume $\sum_{i\in F}z_i^2\le16\log\det(I+K_F)$. On a chosen subfamily of size $m$, assume $|z_i|\ge\theta>0$ and that the total squared distance of the $2m$ vectors to a common subspace of dimension $r\ge1$ is at most $m\theta^2/32$. For $b=32/\theta^2\ge1$,
$$m\le 2br\log(4b).$$

## Why it works

Project onto the subspace. The Gram matrix is $B+R$ for the projected and residual vectors. Both are positive semidefinite, $\operatorname{rank} B\le r$, $\operatorname{tr} B\le2m$ and $\operatorname{tr} R\le m\theta^2/32$. Concavity at $I+B$ bounds the log determinant by
$$r\log(1+2m/r)+\operatorname{tr}((I+B)^{-1}R)\le r\log(1+2m/r)+m\theta^2/32.$$
Use the hypothesis on that same subfamily. CHECKED. For $x=m/r$ this gives $x\le b\log(1+2x)$. Use $1+2x\le2b(1+x/b)\le4b e^{x/(2b)}$ and absorb half.

In the paper a dyadic chord class is covered by neighborhoods of $r$ endpoint representatives. The kernel distance bound makes their span cheap. This is the counting payoff of imposing the determinant budget on all subsets during sign averaging.

## Limits

The full-family inequality alone lets distant vectors pay for a dense cluster. The conclusion deteriorates at small $\theta$. A rank lower bound on the full matrix does not provide the required approximation. I did not audit the deterministic optimization or the construction of the endpoint cover.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested as a check on an assumed Gram description of boundary defects. Put many disjoint small patches into one proposed low-dimensional subspace and measure the residual trace. Failure of the subset inequality already on these patches, or a threshold tending to zero with the spacing, defeats the count.
