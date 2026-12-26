---
name: Paired edge precisions and entropy rigidity
does: A pointwise precision decomposition makes an averaged conditional entropy inequality force Gaussian laws.
use_when: Covariances vary with a random environment and a local constraint removes one degree of freedom.
kind: rigidity
field: Anderson disorder on regular graphs
status: proved
checked: CHECKED by Codex — checked the score projection, rerooting factor and necessity of the second endpoint. Did not verify the graph entropy lower bound or tree estimates.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/05-rigidity.tex#L115-L151 §5, whitening | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fixed-energy-universality-for-weak-Anderson-disorder-on-random-regular-graphs-October-5-2026/build/sections/05-rigidity.tex#L250-L499 §5, heat flow and equality
found: 2026-12-22
---

## Statement

**PROVED, in whitened coordinates.** Use a random rooted \(d\)-regular tree, \(d\ge3\), with environment and conditional laws invariant under reversal of a uniformly sampled oriented edge. At each root take a conditionally centered star vector \(L_o\in\mathbb R^d\otimes\mathbb R^m\) with finite conditional second moment and integrable \(\log(1+E_\omega\|L_o\|^2)\), where \(E_\omega\) conditions on the environment. Read the same conditional edge law from both ends by coisometries \(R_i\) to \(\mathbb R^2\otimes\mathbb R^m\) in common coordinates. Maps act spatially, preserving colors. Assume
\[
 \sum_i R_i^T A_{oi}R_i=I,\qquad A_{oi}+A_{io}=I,\quad 0<A_{oi}<I.
\]
Assume each spatial reading plane is \(\operatorname{span}(w_o,a_i)\) for a unit center \(w_o\) and pairwise nonparallel, nonorthogonal unit directions \(a_i\) spanning \(w_o^\perp\). In each edge plane the two endpoint center lines are distinct and nonorthogonal. With independent standard Gaussian noise \(G\) of the appropriate dimension, define
\[
 D(s)=E_{\rm env}\big[h_\omega(L_o+\sqrt{s}G)
 -\tfrac12\sum_i h_\omega(R_i L_o+\sqrt{s}G)\big]
\]
using differential entropy conditional on the environment. If \(D(1)\ge0\), the conditional stars are Gaussian with covariance \(I_d\otimes C\), \(C\ge0\) common along edges. Ergodicity makes \(C\) deterministic.

## Why it works

**PROVED / CITED.** For the smoothed star \(X\) with score \(u=\nabla\log p\), the marginal score \(u_i(R_iX)\) is \(E_\omega[R_i u\mid R_i X]\). Projection in the \(A_{oi}\) metric and edge reversal pair the two endpoint costs to half of ordinary summed edge Fisher information. De Bruijn's identity gives
\[
 2D'(s)=E\sum_i\|A_{oi}^{1/2}(R_i u-u_i)\|^2.
\]
**CHECKED.** At infinite noise the dimensional terms cancel and the log moment dominates the normalized entropy correction. Hence \(D\) increases to zero and must be zero after 1. At one common smoothing time the score equalities imply the log Hessian commutes with all reading projections. On the complement of the center, nonorthogonality forces the same color Hessian on every line. Its dependence on each of at least two separate coordinate blocks makes it constant. On an edge the other endpoint rotates the decomposition by an angle with nonzero sine and cosine, forcing the central Hessian to equal that constant too. Divide out the Gaussian characteristic function.

## Limits

**CHECKED.** With only one endpoint the central density could remain arbitrary. Averaging covariances before whitening can destroy the precision identities. Row 07 needs a separate conditional counting argument for \(D(1)\ge0\). The tree precision comes from the quadratic edge contribution \(|X_i+g_i Z|^2/\Im g_i\) for incoming complex cavity value \(g_i\) with positive imaginary part.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct gap use.** A Gaussian fluctuation comparison on a tree omits plaquette cycles. Test the precision identity and entropy sign around a single square after removing gauge redundancy. Even a successful Gaussian equality needs another input to exclude massless modes.
- **ARGUED · [Anderson mobility edge on regular graphs](https://arxiv.org/abs/2603.14230) (2026-12-22), untested.** Ask for GOE local statistics approaching the transition from the delocalized side. Test integrability of the whitened entropy and degeneracy of the endpoint matrices as energy changes. Loss of quantitative rigidity would prevent this proof from being uniform up to the edge. A phase diagram alone does not give local statistics.
