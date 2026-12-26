---
name: Charging cyclic steps to a free p-adic factor
does: Deduct k steps from a uniform cyclic-series budget after adjoining k growing cyclic groups.
use_when: One finite auxiliary factor could share steps with the original group and its exponent is adjustable.
kind: bound
field: Finite group theory
status: proved
checked: Codex checked the chain compactness argument and the finite-kernel exclusion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026.pdf §5.3, product-series lemma, applied in §6.3
found: 2026-12-26
---

## Statement

PROVED. For a finite p-group P write $\ell(P)$ for the minimum number of cyclic factors in a subnormal chain from 1 to P. If $\ell(P\times(C_{p^r})^k)\le l$ for every $r\ge1$, where k and l are fixed nonnegative integers, then $k+\ell(P)\le l$.

## Why it works

CHECKED. Pad chains by repetitions. At every level there are finitely many choices. Any finite set of projection constraints is satisfied by projecting from the largest level. Compactness gives a compatible family even without surjectivity between the sets of chains. The selected subgroups project onto one another. Compatible coset representatives and compatible cyclic generators exist by the same finite-constraint argument. Thus the limit chain $H_i$ in $P\times\mathbb Z_p^k$ has procyclic factors.

Write $A_i$ for its projections to $\mathbb Z_p^k$ and $J_i=H_i\cap P$. The kernel of $H_i/H_{i-1}\to A_i/A_{i-1}$ is $J_i/J_{i-1}$, by correcting a representative with the same projection. Exactly k steps increase rank, each by one. At each such step the middle factor is infinite procyclic pro-p, hence torsion-free. Its finite kernel vanishes. Delete those k repetitions in the J-chain.

## Limits

Unbounded r suffice by projection. A single finite cyclic factor can have a nontrivial finite kernel over a cyclic image, so that step of the argument would fail. No claim about the necessity of unbounded r. I did not verify the Morava-theoretic comparison producing the family.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No use identified. Refinement does not exhibit the Wilson degrees of freedom as compatible cyclic series with bounded length.
