---
name: Closed Bernstein covers with local dual certificates
does: Eliminate two nuisance scores and certify the remaining inequality on closed intervals with different witnesses.
use_when: A search over possible decision sequences leaves inequalities affine in scores and polynomial in one shape variable.
kind: computation-to-proof
field: Certified inequalities and planar optimization
status: proved
checked: Codex checked the elimination signs, endpoint coefficients and split-square example by hand
source: https://hexagonmath.org/2612.05882v2 appendix on the two finite suffix tests, score elimination and interval test. Prior entry 2612.29420v1 §§8.6, 15 and 2612.27837v1 §§1, 7, see below
found: 2026-12-22
---

## Statement

CITED baseline from the library. Cover a compact box by closed child boxes with verified union. On each leaf rescale to a unit cube. A lower polynomial bound with nonnegative coefficients in the tensor Bernstein basis suffices. The lower witness may change between leaves. For a nonnegative integer convolution, radix larger than the product of the two coefficient sums avoids carries. Keep positive and negative parts separate. Earlier sources [Huang](https://arxiv.org/html/2612.29420v1) and [Chhabra and Som](https://arxiv.org/html/2612.27837v1) as recorded in the 2026-12-18 entry.

PROVED extension in the Nelder–Mead paper. On a nondegenerate interval $[l,r]$ impose rows $n_i\cdot u+f_i(t)\ge0$ with constant $n_i\in\mathbb R^2$, scores $u\in\mathbb R^2$, quadratic or lower $f_i$. Let $\Delta=d(t)\cdot u+e(t)$ with affine $d$ and quadratic $e$. The following are sufficient certificates.

* A nonnegative combination killing the normals whose nonzero residual quadratic has nonpositive Bernstein coefficients rules out the interior. Check endpoints separately.
* For sign $\epsilon=\pm1$ solve $\lambda n_i+\mu n_j=\epsilon d$ using independent normals. If both affine weights are nonnegative at both ends, $\epsilon\Delta$ is at least the smallest cubic Bernstein coefficient of $P=\epsilon e-\lambda f_i-\mu f_j$ on the whole interval. Nonnegative lower bounds for both signs force $\Delta=0$. One bound strictly above an admissible convex upper envelope at both endpoints excludes the leaf.

## Why it works

CHECKED. Add the inequalities before bounding the residual. A zero normal, an opposite pair, or a triple weighted by absolute cyclic determinants of common strict sign cancels all score terms. For $f=a+bt+ct^2$ the middle coefficient is $a+b(l+r)/2+clr$. For a cubic, take $P(l)$ and $P(r)$ as the outer coefficients. With $h=(r-l)/3$ the two inner coefficients are $P(l)+hP'(l)$ and $P(r)-hP'(r)$ by endpoint differentiation. Interior basis weights are positive. Splitting $(2x-1)^2$ at $1/2$ gives $(1-u)^2$ and $u^2$ on the children, still zero at their common end.

## Limits

A failed witness is inconclusive. Excluding equality needs a separate premise such as positive area. I did not replay the paper's word enumeration, the earlier papers or their compiled certificates.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. For a finite Wilson character truncation, eliminate two free expectations using positivity rows before subdividing the coupling interval. Test first whether a signed truncation tail can be bounded uniformly on the two tori. Without that bound a finite certificate addresses only the truncation.
