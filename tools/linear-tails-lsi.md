---
name: From subgaussian linear forms to logarithmic Sobolev
does: Turn uniform Gaussian tails of projections into an entropy inequality independent of dimension.
use_when: A log-concave density admits linear tests but no uniform lower Hessian bound.
kind: concentration
field: Probability
status: proved
checked: CHECKED by Codex for normalization against the one-dimensional normal, no verification of the full contradiction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf §1 main theorem, §§3–7
found: 2026-12-22
---

## Statement

**PROVED** For every $n\ge1$ let $X\sim\mu$ be centered with a log-concave Lebesgue density on $\mathbb R^n$. If $a>0$ and $\sup_{|\theta|=1}E e^{(\theta\cdot X)^2/a^2}\le2$, then for every $f\in C_c^\infty$,
$$
 E[f^2\log f^2]-E[f^2]\log E[f^2]\le C a^2 E|\nabla f|^2
$$
with an absolute $C$. Use $0\log0=0$.

## Why it works

**PROVED** Normalize hypothetical failures to fixed entropy constant and vanishing linear scale. Extremizers after smoothing or a gap eigenfunction yield a critical vector whose normalized squared prediction approaches $e^{-r}$ on a noise interval via [score deletion](score-deletion.md). Gaussian orthogonality forces successive symmetric derivatives near equality. Average their one-index Gram matrices over many orders. Symmetry controls weighted commutators, enabling a scalar lognormal fluctuation test on frozen blocks. [Capped observations](covariance-scales.md) cost at most $9/4$ asymptotically, while the scalar lower bound grows without bound as time and cap increase after the sequence limit.

## Limits

**CHECKED** A normal of variance $\sigma^2$ needs $a^2\ge8\sigma^2/3$ by its Gaussian integral. Variance control alone gives no exponential-square moment for a Laplace law. The paper supplies an existence argument, no small numerical $C$ for a threshold test. I did not independently verify §§3, 5–6 or the limiting lower bound.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), direct use failed. Embedded link coordinates have singular support and their orbit averages need not be log-concave. Test any proposed convex coordinates for a single direction with subgaussian scale growing in the cutoff. Even success gives a configuration-space inequality, requiring a separate comparison to time transfer.
- **ARGUED** Kannan–Lovász–Simonovits problem (2026-12-22), test a decomposition into uniformly subgaussian pieces with controlled between-piece variance. Isotropic exponential marginals defeat a single-piece reduction.
