---
name: Finite jets for a local map with singular output measure
does: Reduce a local operator to finitely many derivatives and remove positive orders by related commutators.
use_when: The test variables are smooth but the target spectral measure need not have a density.
kind: rigidity
field: Operator algebras and distributions
status: proved
checked: CHECKED here via Sobolev factorization, a common exceptional set and the leading commutator
source: [Family 286, §11, graph locality, finite jets and elimination of derivatives](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmeticity-of-twisted-finite-correspondences-for-lattices-over-local-fields-September-23-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED local mechanism. In an open Euclidean chart $U$ of dimension $d$ let $\nu$ be a finite Radon measure and $H_q$ a measurable separable Hilbert field. Let $T:C_c^\infty(U)\to L^2(\nu;H_q)$ be linear, supported on the test's support up to $\nu$-null sets, and bounded by $C\|f\|_{C^r}$ on tests in a fixed compact box interior to $U$. On any smaller open box, for tests supported there,
\[
 (Tf)(q)=\sum_{|\alpha|\le b}a_\alpha(q)\partial^\alpha f(q)
\]
in $L^2$, with locally square-integrable measurable coefficients. Integers $a>r+d/2$, $b>a+d/2$ suffice.

PROVED elimination step in the paper's coordinates. Suppose finitely many such maps $T_i$ and $T$ have common upper order $m$, $T_i(g_i f)=g_i T_i(f)$ for smooth real $g_i$, and their order-$m$ symbols are $\sigma_{T_i}=c_i(q)\sigma_T$. If the $dg_i(q)$ with $c_i(q)\ne0$ span the cotangent space almost everywhere, all symbols of positive order $m$ vanish. If the same comparison holds at each reduced order, the maps are multiplication on tests.

## Why it works

CHECKED. Cut off on a coordinate torus. The map from $H^a$ is bounded, and $H^b\to H^a$ is Hilbert–Schmidt by Fourier summation. Tonelli on a basis of $H^b$ produces bounded pointwise functionals almost everywhere. Use dense tests in a countable basis of boxes to put their supports at $q$ on one common full-measure set. A Taylor remainder vanishing through $b$ has vanishing $C^b$ norm after shrinking its support with a scaled cutoff. Cutoff monomials recover the coefficients by triangular inversion. The degree $m-1$ commutator extracts the directional derivative of the top symbol in covariable direction $dg_i$. Spanning and homogeneity force zero.

## Limits

Pointwise evaluation uses appropriate versions of the outputs. A commutator in only one direction leaves tangential derivatives. Strong commutation of unbounded operators further needs common graph cores and cutoff convergence. I did not verify the geometric construction of these cores or the symbol comparison in every rank.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. For continuum contact terms on a singular spectral measure, first test for a common finite derivative bound and sufficiently many independent invariant multipliers. If all differentials vanish at a relevant singular orbit the elimination fails there. This could help field identification, with no direct pressure bound.
