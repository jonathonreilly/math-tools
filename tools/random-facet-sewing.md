---
name: Second-moment sewing with an unrevealed facet
does: Recover a gluing cost by averaging nested cuts and gain a summable corner factor.
use_when: A path can be extended at many scales but recognition of its cuts is expensive near corners.
kind: local-to-global
field: Planar probability
status: proved
checked: Codex checked conditional rounding, moment division, and the marked displacement sum. Geometric existence of all connectors was not verified.
source: 237.12 random supports https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/sewing.tex#L29-L58 · 237.12 band crossings and corner gain https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/sewing.tex#L118-L232 · 237.12 two axial marks https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-marked-polygon-estimates-and-sharp-finite-bridge-moments-September-26-2026/build/sections/introduction.tex#L27-L56
found: 2026-12-22
---

## Statement

**PROVED** In a window of width comparable to \(\ell\ge1\), let \(E_r\ge0\) be a source mass measurable from the inner supports and \(b_r\ge0\) the weighted number of its recoveries on a common target of mass \(\mathcal K\). Average over levels and support randomness, using the **same** supports for paired tests. For a common \(F>0\), assume \(\int b_r\ge cF\,\mathbb E E_r\) and for \(s\ge r\) the integrated product is at most
\[
 CF\,\mathbb E E_r\,(1+\min(g,t))^{-1/2}\min(1,t/(1+g)),
 \quad g=s-r,\quad 1\le t\le\ell ,
\]
where integrals include support randomness. Assume level density or unit-bin probability at most \(C/\ell\) and independent level draws. Then for every \(0<\eta<1/2\)
\[
 \overline E\le C_\eta\mathcal K F^{-1}\ell^{-1/2}(t/\ell)^\eta.
\]
For a chord of endpoint separation comparable to \(\ell\), \(t\) is the smaller dyadic corner distance capped at \(\ell\). Closing into a polygon has \(F\asymp\ell^{-5/4}\).

## Why it works

**PROVED** Perturb each support moving outward at unit speed by \(\epsilon R f(V+A r/R)\), with independent phases \(V\) uniform modulo one and slopes \(A\) uniform on \([-1,1]\) per facet, \(f\) the period-one triangular wave with slopes \(\pm1\), \(0<\epsilon<1\). Round monotonically with bounded error. Trim connector mass to a common \(F\). For two recoveries keep only one outer completion. The two intervening crossings each cost \(O((1+\min(g,t))^{-1/4})\). Drop the adjacent outer facet before bounding them.

**CHECKED** Conditional on the inner phases, slopes stay uniform. In a window \(O(R)\) the wave has boundedly many branches so the unrevealed adjacent facet hits an interval of size \(O(t)\) with probability \(O(\min(1,t/(1+g)))\), including bounded rounding. Integrating in \(g\) gives \(O(\sqrt t(1+\log(\ell/t))/\ell)\). Cauchy–Schwarz on the averaged recovery count gives the claim. The \(O(1+j)\) corners at \(t/\ell\asymp2^{-j}\) now sum.

**PROVED** In the critical honeycomb application partition interior visits by triangle type, lattice parity and incident directions before squaring. Axial pairs cost \(O(R)\) per visit. For other pairs this produces translated axial marks separated by \(P=P_1e_1+P_2e_2\) in a \(60^\circ\) unit lattice basis with positive integer components and even \(d=P_1+P_2\). At activity \((2\cos(\pi/8))^{-1}\) per vertex, on period \(kP,\ k\ge2\) integer, \(N=kd\), the mass of simple unoriented polygons through the two specified translates of a crossed axial edge is \(\le CN^{-4/3}(N/d)^{15/8}\). Choose \(N\asymp R\) large enough to inject the closure. **CHECKED** Summing over \(O(R^2)\) origins and \(O(d)\) displacements at distance \(d\le CR\) costs \(O(R^{8/3})\). Sewing adds \(R^{3/4}\), giving \(R^{41/12}\).

## Limits

The marked estimate is a distinct hard input. Its ratio exponent must be strictly below two for this bounded sum. Randomness cannot be reused after conditioning on the corner event. Independent supports for the two tests would give a different second moment.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A sheet crossing generally has a whole boundary curve and lacks bounded recovery from two cut points. Test multiplicity on a flat interface before considering this.
- Planar self-avoiding walk convergence to SLE₈⁄₃ (2026-12-22) — ARGUED, open. Try to turn two-point crossing estimates into tightness bounds near polygonal boundaries. A second moment alone would not supply multi-crossing control.
