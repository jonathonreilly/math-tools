---
name: Nullspace amplification by Hilbert multipliers
does: Convert a vanishing weighted mean into many independent null vectors using a conditionally negative ratio.
use_when: A nonnegative energy has a null vector with signed pair products and low nullity.
kind: rigidity
field: Neumann spectrum and potential theory
status: proved
checked: CHECKED by Codex for the polarization, rank implication and atomic correction. Planar spectral inputs not fully verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Strict-hot-spots-and-absence-of-interior-critical-points-on-smooth-simply-connected-planar-domains-September-24-2026/main.pdf §§2–4, boundary multiplier identity and §§5–6, Hilbert multipliers
found: 2026-12-22
---

## Statement

**PROVED · Abstract multiplier step.** Let $S$ be a compact metric space with a finite nonatomic full-support measure. Let $g$ be a continuous real vector field, $E$ a positive semidefinite quadratic form defined on a linear space containing every Lipschitz scalar multiple of $g$. Assume $E(g)=0$ and for real Lipschitz $b$,
\[
 E(bg)=\tfrac12\iint N(s,t)(b(s)-b(t))^2 g(s)\cdot g(t)\,ds\,dt .
\]
Assume $N$ symmetric, measurable, positive finite off diagonal, $K$ bounded measurable strictly positive, and $D(s,t)=K(s)K(t)/N(s,t)$ off diagonal, zero on it. Suppose $D$ is conditionally negative on every finite set and $D(s,t)\le C d(s,t)^2$. Then there is an injective Lipschitz Hilbert map $b$ with squared distances $D$ whose orthonormal coordinates satisfy
\[
 \sum_j E(b_jg)=\tfrac12\left|\int K g\right|^2.
\]
If the mean vanishes and the image of $\{g\ne0\}$ has affine dimension at least $k$, the nullity is at least $k+1$.

## Why it works

**CHECKED** Anchor $D$ at $s_0$. The Gram kernel $(D(s,s_0)+D(t,s_0)-D(s,t))/2$ is positive by inserting a balancing coefficient. Complete its span modulo null vectors. The Lipschitz bound makes the image separable and positivity gives injectivity. Partial sums of squared differences are dominated by $D$, so the energy sum factors by integration. Vanishing forces each term to vanish. Choose $k+1$ affinely independent image points in the support where $g\ne0$. Some $k$ coordinate differences have an invertible minor. Together with $g$ the corresponding multiples are independent. Polarization gives a null subspace.

**PROVED · Construction in the paper.** For a bounded smooth simply connected planar domain use the first positive Neumann eigenspace with eigenvalue $\mu$. For tangent vector fields subtract $\mu\|X\|^2$ from integrated squared divergence plus squared curl. Hodge splitting and the strict Dirichlet comparison leave precisely gradients of first Neumann modes in the nullspace. Take the Helmholtz extension of boundary data to define $E$. On the conformal disk take $g$ the pulled-back boundary gradient, $K$ the perturbed Poisson kernel at a proposed critical point and $N$ the sum of $1/(\pi|s-t|^2)$ and the potential correction. Subtract $E(g,b^2g)=0$ in bilinear notation from $E(bg)$, cancelling local curvature. The [reciprocal argument](reciprocal-resolvent.md) supplies $D$, and the mean is the interior gradient. A dense nonzero set forces affine dimension at least two since a circle cannot embed in a line. This contradicts the paper's multiplicity bound two. On an open zero arc, two independent modes with constant traces there give a nontrivial combination with both Cauchy traces zero, excluded by continuation.

## Limits

**CHECKED** With atoms of masses $p_i$, the right side loses $\frac12\sum_i p_i^2 K_i^2|g_i|^2$, since the diagonal in the distance sum contributes zero. This matters for discrete data. An approximate null vector adds the polarization defect $E(g,b^2g)$. The result counts exact zeros unless a quantitative lower Gram bound is supplied.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for the direct class kernel.** The idea would turn a vanishing observed projection of an extremal state into excess multiplicity. First test conditional negativity. The three-angle [countertest](reciprocal-resolvent.md) fails at weak coupling, even before seeking a nullity bound.
- **ARGUED · Hot spots on nonsmooth simply connected domains (2026-12-22), untested.** Check the multiplier domain and boundary trace regularity first. The finite Gram argument alone does not need a smooth curve.
