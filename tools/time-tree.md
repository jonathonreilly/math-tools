---
name: Square summation on a common time tree
does: Combine mass improvement and relative-depth localization into a summable sequence of Hilbert energies.
use_when: Frequency bounds are uniform but summing them would lose the number of frequencies.
kind: multiscale
field: Dispersive equations
status: proved
checked: CHECKED by Codex by deriving an explicit constant and a counterexample at the linear mass exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-convergence-for-the-planar-Schrodinger-equation-September-24-2026/paper.pdf §9 common time tree and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-pointwise-convergence-for-the-Schrodinger-equation-in-higher-dimensions-September-24-2026/paper.pdf §8 dual square sum
found: 2026-12-22
---

## Statement

**PROVED** (abstract form of both proofs). Let a nonnegative additive mass $m$ on one binary tree have root mass $M<\infty$. For $j\ge1$ let $G_j$ be additive Hilbert vectors on the tree through depth $2j$, with root energy at most $A\sum_{|I|=j}\|G_j(I)\|^2+e_j$, $A\ge0$, $e_j\ge0$ summable. If for every node $J$ at depth $j+k$, $0\le k\le j$,
$$
 \|G_j(J)\|^2\le B\,2^{-sk}m_J^\alpha,\qquad s>0,\quad\alpha>1,
$$
the sum of root energies is finite. The papers absorb the Sobolev normalization into $G_j$ and take $\alpha=3/2-1/p$ by geometrically averaging the mass bound $C m_J^{2-2/p}$ and the spatial bound $C2^{-2sk}m_J$, with $p>2$.

## Why it works

**CHECKED** Let $W=\sum_{k\ge1}2^{-sk/2}$. Starting at each $I$ of depth $j$, follow the heavier child for $j$ steps. Add the discarded lighter children and terminal vector, then use Cauchy with weights $2^{-sk/2}$ (terminal repeats the last weight). For fixed $k$ the discarded children's parents are distinct across $j,I$ since their depths are $j+k-1$. For $a\ge b$, $(a+b)^\alpha-a^\alpha-b^\alpha\ge(2^\alpha-2)b^\alpha$ by monotonicity in $a$. Its tree sum telescopes. Thus the total is at most
$$
 \sum_j e_j+2ABW^2 M^\alpha(1+(2^\alpha-2)^{-1}).
$$

## Limits

**CHECKED** At $\alpha=1$ take equal binary splits, $M=1,s=1$, and $G_j(J)=2^{j/2}m_J e_I$ below each level-$j$ node $I$ with distinct orthonormal $e_I$. Extend additively upward. Both estimates hold with unit constants and every root energy is one. I did not audit the full short-time weak estimates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), worth trying for a common distribution of boundary labels across scales. Check a localized squared response bound with a strictly superlinear mass exponent and no cutoff factor. Compare first with orthogonal disjoint labels as above. Changing the tree separately for each scale loses the proof.
