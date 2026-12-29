---
name: Repairing short gaps with separated phase derivatives
does: Raise a Fourier profile on its small-value intervals at a cost proportional to the square root of their total length.
use_when: A function has short bad intervals and known leading endpoint phases inside the target band.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, transition scale, derivative separation and variation bounds
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nearly-minimal-maxima-and-positive-minima-of-Littlewood-polynomials-October-5-2026/littlewood-lower-envelope.pdf §5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ultraflat-real-Littlewood-polynomials-October-5-2026/ultraflat-real-littlewood-polynomials.pdf §5 (joining variant)
found: 2026-12-26
---

## Statement

**PROVED** Write \(e(x)=\exp(2\pi ix)\). Let \(0<\delta<1/100,\ b=1/8,\ K=\sqrt{(1+\delta)^3/(1-\delta)}\). Smooth functions \(B_N\) on the circle satisfy \(B_N(-t)=\overline{B_N(t)}\) and have common smooth modulus \(B\le K\) zero near \(0,1/2\). On the positive half-circle \(\{B\ge b\}\) is a nonempty finite union of disjoint nondegenerate closed intervals with complementary gaps of total length \(0<L\le10\delta\). Near every interior gap endpoint \(z\), assume \(B_N=B e(\alpha_z+N\psi_z)\) for fixed real constants and quadratic phases with \(0<\psi'_z(z)<1\), on fixed neighborhoods.

For all sufficiently large integers \(N\) a continuous correction \(R_N\) with the same symmetry, supported on closed gaps and reflections, satisfies
\[
 b-o(1)\le |B_N+R_N|\le K,\quad
 \sqrt N\max_{0\le k<N}|\widehat R_N(k)|\le D\sqrt\delta,\quad
 \sum_{k\notin[0,N)}|\widehat R_N(k)|=O_{\rm data}(N^{-1/4})
\]
for absolute \(D\).

## Why it works

**CHECKED** In each gap of length \(l\) assign the middle linear sweep of phase derivative a disjoint interval of length \(l/(4L)\) inside \((1/4,3/4)\). Its curvature is at least \(1/(4L)\). Match the prescribed derivatives at the two ends by short linear sweeps with sum of inverse square roots of absolute slopes over all outer pieces at most \(\sqrt\delta\). At most one middle sweep and its reflection are near \(k/N\). Quadratic integration with bounded variation costs \(O(\sqrt{L/N})\) there and first derivative bounds cost \(O_{\rm data}(1/N)\) on the other middle sweeps.

Use amplitude \(1/2\), an affine phase offset matching both endpoints modulo one, and smooth ramps of width \(w=N^{-3/4}\) from zero at interior joins. On the ramps phase mismatch is \(O_{\rm data}(Nw^2+w)=o(1)\). Elsewhere inside a gap the minimum is at least \(1/2-b\). Use derivative \(1/8\) and real positive values at reflection points.

## Limits

**PROVED** Exterior integration by parts cancels first boundary values. A second pass costs \(O_{\rm data}(1+w^{-1})\) in integrated amplitude derivatives, giving a summed tail \(O_{\rm data}((Nw)^{-1})\). Neither a transition as wide as \(N^{-1/2}\) nor as narrow as \(1/N\) gives both vanishing errors by this proof. I did not audit every second derivative estimate. The later joining variant interpolates modulus directly and has no shrinking ramps.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. A correction to a Wilson density would have to preserve positivity and the original partition function.
