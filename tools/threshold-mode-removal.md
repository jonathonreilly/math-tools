---
name: Removing finitely many modes at a quadratic threshold
does: Uses a weak Sobolev error estimate to prevent eigenvalues from accumulating at a channel opening from below.
use_when: Kinetic energy degenerates at finitely many momenta and smooth interactions are compact only in a weaker norm.
kind: decay-and-gaps
field: Spectral and scattering theory
status: proved
checked: Codex checked the zero-mode subtraction and both absorptions on finite sums. Pair-map inputs were not verified.
source: https://doi.org/10.5281/zenodo.25646277 §3, pp. 5–6, Lemmas 3.1–3.2 and Proposition 3.3. Uniform variant in https://doi.org/10.5281/zenodo.25646184 §10, pp. 22–24
found: 2026-12-27
---

## Statement

**PROVED** (form of the last step). Let \(D=H-\tau\) be self-adjoint. On the finite span of any hypothetical orthonormal eigenvector sequence with eigenvalues of \(D\) increasing to zero from below, let \(v\mapsto g=(g_j)\) be linear into finitely many \(L^2\) channels on bounded momentum sets in a flat two-torus. Work in single coordinate charts, extending by zero. Suppose on a subspace of finite codimension
\[
\langle v,Dv\rangle \ge L(g)-A(\|g\|_{H^{-4}}^2+\|Dv\|^2),\quad
L(g)=\sum_j\int \ell_j(k)|g_j(k)|^2\,dk,\quad
\ell_j(k)\ge c|k-k_j|^2
\]
with \(A,c>0\). Then the sequence cannot exist.

## Why it works

**PROVED** The paper uses a pair map \(X\), \(g\) the critical components of \(X^*v\), and residual \(h=v-XX^*v\). On regular channels square integrability forces the numerator of the energy quotient to vanish on shell. Smooth vector columns and Bessel's inequality allow division with derivative bounds even for sums of eigenvectors. A compactness contradiction then controls the residual and regular components by \(\|g\|_{-4}+\|Dv\|\). Expansion of the quadratic form gives the displayed premise. **CITED** the existence and smoothing estimates of the pair map.

**CHECKED** Impose \(\widehat g_j(n)=0\) for \(|n|\le N\). For higher frequencies subtract the character evaluated at \(k_j\) under the integral, using the missing mean. Thus \(|\widehat g_j(n)|\le C|n| L_j^{1/2}\) by Cauchy–Schwarz. The tail of \(\sum (1+|n|^2)^{-4}|n|^2\) tends to zero. Obtain \(\|g\|_{-4}^2\le\epsilon L(g)\). Choose \(A\epsilon<1\) and a tail with eigenvalues in \((-d,0)\), \(Ad<1\). Any nonzero finite sum there satisfying all constraints has \(\|Dv\|^2\le-d\langle v,Dv\rangle\). Hence a strictly negative \((1-Ad)\langle v,Dv\rangle\) dominates a nonnegative quantity, impossible.

## Limits

**CHECKED** The estimate must hold on combinations. Imposing conditions separately on individual eigenvectors is invalid. This argument neither rules out an eigenvalue at the edge nor gives a gap in a continuum. The error estimate for arbitrary other interactions is open.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no use seen for the vacuum gap. A lower accumulation argument needs a known positive comparison threshold. In three spatial dimensions the same tail sums for Sobolev exponent \(s>5/2\), but the pair-map estimate would have to be supplied first.
