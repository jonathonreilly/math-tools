---
name: Subtracting the gradient index with a matched divergence penalty
does: Turn a constrained vector count into an unconstrained negative index minus a scalar Schrödinger count.
use_when: A Helmholtz splitting survives multiplication inside both curl and divergence squares.
kind: counting
field: Spectral theory of waveguides
status: proved
checked: CHECKED by Codex by orthogonal splitting and a singular-value comparison at a positive threshold
source: https://doi.org/10.5281/zenodo.25649591 supplement §S7.1 pp. 19–20 Theorem S7.1 and §S7.2 pp. 20–21
found: 2026-12-26
---

## Statement

PROVED. On \(\mathbb R^2\) take \(\omega,t>0,\ \beta=t\omega,\ 0<M^2\le\epsilon(x)\le N^2\) real measurable, \(\{\epsilon>t^2\}\) bounded. In curl, div and gradient use \(\partial_z=i\beta\). Let ind be maximal dimension of a strictly negative subspace. With form domain \(H^1(\mathbb R^2;\mathbb C^3)\) define
\[
 B[H]=\int\left[\epsilon^{-1}(|\operatorname{curl}_\beta H|^2+
 |\operatorname{div}_\beta H|^2)-\omega^2|H|^2\right]dx .
\]
Then \(\operatorname{ind}(B|_{\ker\operatorname{div}_\beta})=\operatorname{ind} B-\operatorname{ind}(-\Delta-\omega^2(\epsilon-t^2))\), the scalar form on \(H^1\). For a lossless, axially invariant open dielectric with permeability one and \((N-M)/2\le t<N\), this counts modes at frequency \(\omega\) of effective index strictly above t, with multiplicities.

## Why it works

CHECKED. Split off \(\nabla_\beta\phi\) by Fourier projection. Both differential cross terms vanish separately, as does the unweighted mass cross term. With \(A=-\Delta+\beta^2\), \(\rho=A\phi\) ranges over all of \(L^2\) since \(\beta>0\). Set \(\rho=\sqrt\epsilon\,v\). The gradient form is \(\|v\|^2-\omega^2\|Tv\|^2\), \(T=A^{-1/2}\sqrt\epsilon\). Exchange \(T^*T\) for \(TT^*\) on the positive spectral interval above \(\omega^{-2}\), then conjugate by \(A^{1/2}\). The scalar negative index is finite by bracketing in a bounded box. Matching the two weights makes the scalar correction exactly the weak-guidance count.

PROVED use. On a rectangular filled core split off the exterior. On a free strip of depth D each tangential frequency k costs at least \(k\tanh(kD)\) times squared boundary amplitude by minimizing the one-dimensional energy. Only frequencies below the boundary coupling threshold require extra linear constraints.

## Limits

The mode interpretation uses the upward-crossing result in Lemma S3.1. The algebra alone only counts at fixed β. At β=0 the inverse used above is unbounded. The edge constants and computer-assisted results were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for direct covariant substitution. Covariant curl of a gradient contains the curvature commutator, so the two differential terms no longer split. Even the flat identity separates polarizations without opening a gap.
