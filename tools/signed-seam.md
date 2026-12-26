---
name: One-bit exchange for signed insertions
does: A swap valid for all four inside–outside pairings compares two small signed responses without dividing by either response.
use_when: An exterior only sees one monotone connection bit and a positive calibration test is available.
kind: comparison
field: Percolation with shared random geometry
status: proved
checked: Codex, verified the signed factorization, selection invariance and calibration uniqueness
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-critical-crossings-to-quenched-near-critical-universality-in-Voronoi-percolation-October-5-2026/critical-crossings-quenched-near-critical-universality-voronoi-percolation.pdf §§6–7 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-critical-crossings-to-quenched-near-critical-universality-in-Voronoi-percolation-October-5-2026/build/sections/06-sewing.tex#L299
found: 2026-12-22
---

## Statement

**PROVED** (exchange step). In two independent copies let the tests have respective exterior responses \(f(\mathbf h),g(b)\) bounded by one. Feed each a local insertion of type \(s\) or \(d\), integrate the first against a finite zero-mass signed history measure \(w\), the second against \(\Delta=\delta_1-\delta_0\). Write \(K_s,K_d\) for the first expected signed responses and \(S,D\) for the second, in type order. Suppose on a good event there is a product-law-preserving involution exchanging interiors and their insertion types. Require that each interior induces **one** monotone Boolean map applied identically at every history coordinate and also in the single-bit test, independent of which exterior receives it. The exterior functions remain unchanged. The good event is invariant and the exchange is fixed before integrating imposed bits. If the two signed products before and after have absolute integrals over the omitted configurations at most \(\epsilon_s,\epsilon_d\), then
\[
 |K_s D-K_d S|\le\epsilon_s+\epsilon_d .
\]
The statement allows additional histories fixed first, then integrated with their variation cost.

## Why it works

**CHECKED.** For a monotone Boolean \(\phi\), centering multiplies the unmodified signed response by \(\phi(1)-\phi(0)\), since \(\phi\) is constant or identity. Both factors multiply in either order. The equality is after integration. Choose the first successful annulus only if each candidate swap preserves its own success and every earlier success test. Then the partition by first success is invariant piece by piece. A four-run alternating cycle plus four connecting arms transmits exactly one join by planar duality. Requiring this for **all four** sewn geometries and shielding the other replica allows adaptive swaps.

**PROVED.** For fixed separated insertions away from finitely many polygon boundaries, one active label per location in at most two replicas, bounded variations, fixed degree and finite crossing tests in critical Voronoi or triangular percolation, the paper gets \(o(a_s a_d\prod_{i>1} a_i)\) in the order mesh to zero then square half-side to zero. Here \(a_i\) are alternating four-arm costs from the insertion scale to unit distance. A site is a marked nucleus or lattice site, a square forces every intersecting cell. The calibration is a centered rectangle crossing with \(D\ge c a_d\).

To fix an unknown common scale, normalize the integrated first site coefficient to one. If every limiting factor \(0\le c_*\le C\) obeys \(|1-c_* J(h)|\le z+o_h(1)\) for the same bounded square-test integral at a fixed cutoff, then \(J(h)\ge(1-z-o_h(1))/C\). Two candidate factors differ by at most \(2C(z+o_h(1))/(1-z-o_h(1))\). Send \(h\) then the cutoff error \(z\) to zero.

## Limits

I did not check the many-trial gluing or uniform integrability near collisions. An absolute error tending to zero is insufficient if the arm costs also vanish. The full universality theorem takes scalar Cardy convergence as a hypothesis.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** Test two independent copies with exchanged interiors and a common boundary state. Even a two-valued center variable fails if the exterior still distinguishes continuous holonomies. Try holonomies with equal center classification and unequal fundamental characters first. A one-bit reduction of full Wilson data is implausible.
- **ARGUED · Near-critical crossing universality (2026-12-22), open.** For a new percolation geometry first construct a seam whose success survives swapping both assignments, then price failures against both pivotal probabilities.
