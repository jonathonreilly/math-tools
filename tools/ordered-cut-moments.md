---
name: Counting ordered seams with a total gap budget
does: Control the multiplicity of reversible surgery up to logarithms by spending a finite span across all chosen cuts.
use_when: Each recoverable level creates independent bridge factors and the gaps sum to at most the system size.
kind: counting
field: Lattice path combinatorics
status: proved
checked: Codex checked the growing-order estimate and generalized the gap exponent. The geometric encodings of the original seams were not fully verified.
source: 237.06 double-cut factorial moment https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/11.tex#L312-L401 · 237.04 seam moments https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/03_sewing.tex#L190-L251 · 237.04 coupling two recovery lines https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Mass-and-covering-exponents-for-fixed-length-honeycomb-walks-September-26-2026/build/sections/03_sewing.tex#L500-L556
found: 2026-12-22
---

## Statement

**PROVED** For strict honeycomb bridges from one port of height \(R\), diameter at most \(C_0R\) and weight \(\rho^\ell,\ \rho=(2+\sqrt2)^{-1/2}\) per visited vertex, let \(M\) count lines of the other grid direction beyond both endpoints with exactly two crossing ports. Then
\[
 \int\binom M k\,d\mu\le C^k R^2(R/k)^{(k-1)/2}\qquad(1\le k\le c_0R),
 \quad
 \int_{M>\sqrt R\log R}M\,d\mu=O_A(R^{-A})
\]
for every fixed \(A>0\), without normalizing the mass.

**CHECKED** More generally let \(0<\sigma<1\), \(0\le M\le CR\) integer. Suppose for each \(k\) in that range and each list of \(k-1\) positive consecutive gaps \(g_i\) the integrated number of ordered selections of \(k\) distinct increasing levels is at most \(R^d C^k\prod g_i^{\sigma-1}\), vanishing for \(\sum g_i>C_1R\). Here \(d,C,C_1\) are fixed independently of \(k\). Replace \(R^2\) by \(R^d\), \(1/2\) by \(\sigma\), and the threshold by \(R^\sigma\log R\). The conclusion still holds.

## Why it works

**PROVED** The two outside arms and final arch have bounded sums, and the first line and endpoint give \(O(R^2)\) choices. Each gap requires two bridges, each costing \(O(g^{-1/4})\) after dropping mutual avoidance. Ordering gives a binomial moment with no factorial loss.

**CHECKED** Insert \(e^{(k/R)(C_1R-\sum g_i)}\ge1\) and bound the one-gap sum by \(\Gamma(\sigma)(R/k)^\sigma\) by the integral test. Divide by \(\binom{\lfloor T\rfloor}k\ge(\lfloor T\rfloor/k)^k\) for threshold \(T\). After the extra \(CR\) this leaves a polynomial times \((C'k^{1-\sigma}/\log R)^k\). Choose \(k=\lfloor c(\log R)^{1/(1-\sigma)}\rfloor\) with \(c\) small.

**PROVED** A different gain in 237.04 comes from moving two lines together at fixed separation. On a range shorter than that separation, a shift by \(g\) forces four bridges in distinct bands. The gap sum becomes \(O(\log R)\). Fixed high moments already discard multiplicities above \(R^\varepsilon\).

## Limits

Uncontrolled \(C_k\) only supports fixed-moment arguments. Interlacing excursions need a separate reconstruction. Counting labels on the input does not bound inverse multiplicity on the output.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. If a positive expansion assigns a tube many equivalent transverse cuts, test two locked cuts first. The necessary estimate is a summable or harmonic four-piece gap weight after the surface positions are included. Flux branching and signed recoupling can prevent even the ordered factorization.
- Square-lattice self-avoiding walk exponents (2026-12-22) — ARGUED, open. This would control the loss of closing paths if a sharp strip crossing law were available.
