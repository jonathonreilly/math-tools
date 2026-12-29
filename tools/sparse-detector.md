---
name: Densifying a cube around one sparse detector
does: Converts sparse cube correlation into a bounded dual function with a quantitative Gowers norm lower bound.
use_when: An inverse theorem for bounded inputs loses the reciprocal mass of a very thin chart if applied directly.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED by Codex — derived the replacement losses and final cap from the two specified moments. The chart-specific grid estimates remain unaudited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Quasipolynomial-Bounds-for-Arithmetic-Progressions-September-23-2026/paper.pdf §5, detection independent of width, rooted-cube moment argument
found: 2026-12-27
---

## Statement

PROVED, with the needed moment hypotheses isolated. Take a finite abelian group with normalized counting measure, $q\ge2$, $u_\omega=x+\omega\cdot h$ for uniform independent $x,h_1,\ldots,h_q$ and $\omega\in\{0,1\}^q$. Let $\nu\ge0$, $\mathbb E(1+\nu)\le A$, $\mathbb E_{x,h}\prod_\omega\nu(u_\omega)\le C$, $|F_\omega|\le B\nu$ where $B\ge1$, $C>0$. Suppose $|\mathbb E_{x,h}\prod_\omega F_\omega(u_\omega)|\ge\delta_0>0$. Choose a vertex $s$ to keep.

For each other vertex $i$ in turn, define $D_i(u)$ as the conditional expectation of the product of the other current factors given $u_i=u$. Assume throughout the replacements that
$$\left|\mathbb E\big[(\nu-1)|D_i|^2\big]\right|\le\varepsilon,\qquad \mathbb E|D_i|^4\le K,\qquad K>0.$$
Set $b_j=(\delta_j^2/(B^2 A)-\varepsilon)/2$, $\delta_{j+1}=b_j^{3/2}/\sqrt K$ and require $b_j>0$ for the $2^q-1$ steps. One can replace all factors except $s$ by unit phases retaining correlation at least $\Delta=\delta_{2^q-1}$. In that final array each recomputed $D_i$, $i\ne s$, satisfies
$$\|D_i\|_\infty\le B\mathbb E\nu,\qquad
\|D_i\|_{U^q}\ge \Delta^2/(B C^{1/2^q}).$$
Here $\|g\|_{U^q}^{2^q}$ averages the vertex product with conjugation on odd vertices.

## Why it works

CHECKED. Weighted Cauchy–Schwarz gives $\mathbb E(1+\nu)|D_i|^2\ge\delta_j^2/(B^2 A)$. Subtract the error term and divide by two. Hölder gives $\mathbb E|D_i|\ge b_j^{3/2}/\sqrt K$. Use the conjugate phase of $D_i$, arbitrary at zero. Once only $s$ is sparse, its location conditional on $i$ is uniform by a coefficient $\pm1$. Insert $\overline{D_i}$ at $i$ to get $\mathbb E|D_i|^2\ge\Delta^2$, then apply cube Cauchy–Schwarz with $\|F_s\|_{U^q}\le BC^{1/2^q}$.

PROVED. To establish the hypotheses the paper expands four cubes sharing a root for the fourth moment. For the signed error it uses two cubes and duplicates the root inputs one at a time. Factors missing an input leave the inside average under one copy of their positive majorant. Distinct choices on the resulting grid permit cancellation after expanding $\nu-1$. CITED. A bounded inverse theorem is used only after densification.

## Limits

Pairwise uniformity cannot bound a product of several sparse sites pointwise. The two moments must hold for the partially replaced arrays. A small chart-to-group normalization or a growing $q$ can still destroy the gain.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · On a product of independent seam signs try keeping one twisted observable sparse. Expand the rooted fourth moment first. Shared plaquettes or a weight with cutoff-dependent fourth moment would invalidate the comparison. Untested. The later nilsequence step has no direct nonabelian counterpart here.
- Sparse polynomial progression bounds (2026-12-27) · ARGUED · Check distinctness of the cloned polynomial forms before trying any relative inverse theorem. Open.
