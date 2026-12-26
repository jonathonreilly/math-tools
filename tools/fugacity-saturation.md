---
name: Saturation of a harmonic exponent at one fugacity
does: Turn a locally sharp complex upper envelope at one parameter into a matching real exponent across a positive family.
use_when: There is an empty configuration or exact normalization but complex sectors cancel away from it.
kind: comparison
field: Complex analysis and lattice models
status: proved
checked: Codex checked the disk factor, the critical point of cosine and the Laurent convexity step. The analytic upper envelopes are inputs.
source: 237.03 propagation from the empty configuration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-loop-weights-and-planar-nesting-September-26-2026/build/sections/04c_exponent.tex#L98-L169 · 237.12 physical normalization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/saturation.tex#L89-L122 · 237.05 three-circle variant https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Signed-cylinder-propagation-and-marked-polygons-on-the-honeycomb-lattice-September-26-2026/build/sections/cylinder-exponent.tex#L63-L89
found: 2026-12-22
---

## Statement

**PROVED** (abstracted from the disk argument). Let \(D\) be a connected plane domain, \(s_n\to+\infty\), \(b_n\) real, \(\phi\) holomorphic, \(P_n\) nonzero polynomials with nonnegative real coefficients. Suppose
\[
 u_n(z)=(\log |P_n(\phi(z))|-b_n)/s_n\le H(z)+o(1)
\]
locally uniformly for a harmonic \(H\), with \(u_n(z_0)\to H(z_0)\) at one interior point. If \(\phi(z_*)=x>0\) and arbitrarily close to \(z_*\) there are open disks with \(|\phi|\le x\), then
\((\log P_n(x)-b_n)/s_n\to H(z_*)\).

For positive Laurent coefficients and \(\phi(z)=e^z\) use any **real** \(z_*\in D\), with no disk condition. In 237.03, \(s_n=\log N,b_n=0,\phi=2\cos z,\ |\Re z|<\pi\), \(H=1/6-2\Re(z^2)/(3\pi^2)\). The empty family gives equality at \(\pi/2\). This yields the exponent for every fixed \(x>0\).

## Why it works

**CHECKED** On a compact corridor from the anchor to any target disk, \(H+\epsilon_n-u_n\) is nonnegative superharmonic for some \(\epsilon_n\to0\). A disk of radius \(3r\) centered at a good point covers the next radius-\(r\) disk when centers are at most \(r\) apart and the point lies in the first disk. The mean inequality finds a point with at most nine times the deficit. Finitely many steps preserve \(o(1)\). Positivity gives \(|P_n(\phi(z))|\le P_n(x)\) on the target disk. Send the disk to \(z_*\) after the limit. Even at \(x=2\), disks about small positive real angles work.

For Laurent sums use good points tending to \(z_*\), project to real parts by triangle inequality and use convexity of \(\log P_n(e^t)\). Interpolate between \(z_*\) and a fixed real neighbor on the appropriate side. The neighbor has bounded normalized upper value and vanishing interpolation weight.

## Limits

The argument tolerates zeros. It need not give saturation at a specified complex point. Loss \(o(s_n)\) does not imply a bounded ratio. Neither one-sided real estimates nor positivity of real values alone suffice for this proof.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed as a direct exponent test. Normalized free energies can agree to \(o(\log D)\) and still differ by a constant larger than \(1/100\). A seam interpolation would first need nonnegative coefficients and a uniform **absolute** error on a fixed complex corridor. Test a single negative coefficient or pinching zero before pursuing a stronger variant.
- Planar self-avoiding walk convergence to SLE₈⁄₃ (2026-12-22) — ARGUED, open. A possible way to identify real loop exponents in another discretization. Exponents alone do not identify the curve law.
