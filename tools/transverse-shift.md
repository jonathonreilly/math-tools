---
name: Transverse shift of a summable error estimate
does: Two incompatible directions of transfer yield an integrable Laplacian bound even on the source line.
use_when: One slicing has a strict gain away from a line and the other controls one additional difference across it.
kind: bound
field: Lattice potential theory
status: proved
checked: Codex, balanced both exponents and checked the parity and logarithmic summability by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/natural-occupation-measures-critical-square-lattice-fk-interfaces.pdf §§4–5 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Natural-Occupation-Measures-for-Critical-Square-Lattice-FK-Interfaces-October-5-2026/build/sections/04-spectral.tex#L687
found: 2026-12-22
---

## Statement

**PROVED** (deterministic step). On \(\mathbb Z^2\) let \(S\) be a finite set on the horizontal axis, \(r=\mathrm{dist}(z,S)\), \(y=z_2\), and \(G=\Delta_2 H\), where \(\Delta_2\) sums the two central second differences of step two. Assume \(|G|\le A\) at bounded distance, \(|G(z)|\le A |y|^{-2-c}\) for \(|y|\ge1,\ c>0\), and \(|G(z+2e_2)-G(z)|\le A r^{-3}\) at large \(r\) whenever \(|y|\le r/2\). Then
\[
 |G(z)|\le C A(1+r)^{-2-\eta}, \qquad \eta=c/(3+c).
\]
The constant may depend on \(c\) and the distance thresholds. Each parity class has a summable tail even with a logarithmic distance weight.

## Why it works

**CHECKED.** At height \(r^{1-\eta}\) the gain is \((2+c)(1-\eta)-2=\eta\). Move out to that height, rounded upwards in the same parity class, if necessary. All distances on the short path stay comparable to \(r\). Either sign of motion uses at most \(O(r^{1-\eta})\) third differences, costing \(O(A r^{-2-\eta})\). A dyadic annulus about each source contributes at most \(O(A r^{-\eta}\log(2+r))\) with the log.

**PROVED** in the paper by slicing across the charges first. On spectral bands with zeros at one end only, the quadratic stencil coefficient cancels by \(1+i^2=0\). Mixed bands require large logarithmic width and are rare in the current measure. Slicing along the line instead allows a long empty interval of twisted rows and controls third differences. The paper has \(A=C n^{Cb}\) for small charge size \(b\).

## Limits

A third difference at the natural scale without an off-axis gain gives no positive \(\eta\). In applications with a growing prefactor one must choose \(b\) small enough to absorb it at the chosen comparison distance. I did not verify the current measure, width tail or twisted operator estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** For an insertion near a flat cut, look for a stronger normal difference estimate from a tangential transfer direction. In four dimensions the bulk analogue needs exponents \(4+c\) and 5. Test first whether displacing a cut changes its winding or introduces a contact term. No such Wilson estimates are supplied.
