---
name: Complete continuity from local tail orthogonality
does: Turn pairwise separated output tails near finite input sets into norm decay of a linearized map on weakly null sequences.
use_when: High Lipschitz oscillations localize but there is no uniform tail cutoff on bounded sets.
kind: local-to-global
field: Lipschitz-free spaces
status: proved
checked: Codex checked the exceptional-point count, the annular extraction and the order of limits.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Lipschitz-Equivalent-Separable-Banach-Spaces-Need-Not-Be-Linearly-Isomorphic-September-24-2026/paper.pdf §4, shrinking balls and localized linearization, §2.1 for compact reduction
found: 2026-12-26
---

## Statement

PROVED. Let M be a complete separable pointed metric space. Write $\mathcal F(M)$ for the closed span of evaluations in the dual of real Lipschitz functions vanishing at the basepoint, normed by Lipschitz constant. Take a pointed L-Lipschitz map $D:M\to U=(\bigoplus U_n)_2$ with finite-dimensional real Hilbert blocks and fixed orthonormal bases. For every finite set of distinct points assume some neighborhoods and a common cutoff l such that the projections of their D-images to blocks $n\ge l$ lie in mutually orthogonal coordinate subspaces. Then $q\delta_x=D(x)$ extends linearly and takes weakly null sequences to norm-null sequences.

## Why it works

CHECKED. If $\mu_i\rightharpoonup0$ but $\|q\mu_i\|\ge\epsilon$, normalize $b_i=q\mu_i/\|q\mu_i\|$, still weakly null. The scalar $d_i=\langle D,b_i\rangle$ vanishes uniformly on compact sets in the limit. Diagonalize its local Lipschitz constants on a countable base. Points with every limiting local constant ≥ $\eta$ number at most $L^2/\eta^2$. Each requires projection of $b_i$ with liminf norm ≥ $\eta/L$ in a mutually orthogonal tail, since finite heads vanish.

At each exceptional z remove $(d_i-d_i(z))\phi_{z,r}$, where $\phi$ is 1 up to $r/2$, linear down to 0 at r. Each term costs ≤ $3L$, their disjoint sum ≤ $6L$. A uniformly C-Lipschitz test vanishing at z and outside a shrinking ball pairs to zero against a weakly null sequence. Indeed a pairing ≥ $\epsilon$ in modulus would survive at half size after cutting a still smaller hole. Approximate the corresponding molecule within $\epsilon/(6C)$ by finite evaluations and miss all noncentral points **including the basepoint** with that hole. Choose the next ball inside it. The resulting disjoint annular tests have signed sums of Lipschitz norm ≤ $6C$, defining a bounded map to $\ell_1$. CITED. Schur's property contradicts the retained diagonal pairings.

CITED. Compact reduction approximates all $\mu_i$ within $\tau$ on a single compact K. PROVED. At fixed r the remainder is constant on inner balls. Elsewhere cutoff differences cost at most $4|Z|\sup_{K\cup Z}|d_i|/r$ in addition to the local bound, Z the exceptional set. A finite cover controls close pairs, uniform smallness handles distant ones. Pairing costs at most $\eta(\sup_i\|\mu_i\|+\tau)+7L\tau$ in limsup. Send r to zero by the shrinking-ball argument, then $\tau,\eta$ to zero.

## Limits

No rate or uniform bound on the cutoff is obtained. I did not reprove compact reduction. Pointwise smallness alone does not control Lipschitz seminorms.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Failed for direct spatial localization. A nonzero translation-equivariant map on a mixing Hilbert sector sends weakly null translates to outputs of constant norm. One would first need compactness modulo translations and a justified free-space pairing.
