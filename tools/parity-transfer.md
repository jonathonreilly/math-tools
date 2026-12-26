---
name: Resolving a small sector by two trace lengths
does: Transport a small parity gap between regulators despite unknown bulk factors and a spectator field.
use_when: Two nearly equal twisted partitions hide a small positive difference and individual transfer levels are unavailable.
kind: decay-and-gaps
field: Integrable lattice models
status: proved
checked: CHECKED the sector error scale, trace-to-norm inequalities and final shift factor by hand. Bethe solution not certified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-mass-asymptotics-for-the-two-dimensional-O4-lattice-model-October-5-2026/exact-mass-o4.pdf §§4–6, 9–11, parity maximization, matching and recovery
found: 2026-12-22
---

## Statement

**PROVED · Reusable implication.** Let \(t\to\infty,\ n=t/a\in\mathbb N,\ a>0\). For lengths \(s=t,2t\) let \(B_l(s)=\operatorname{Tr}A_l^{s/a}\) for two fixed-at-this-scale nonzero positive compact operators with finite indicated traces. They may be direct sums. Suppose positive reference traces \(Q_l(s)\), \(l=0,1\), satisfy
\[
 \log(Q_1(s)/Q_0(s))=-s m/a+o(t),\quad
 2\log Q_0(t)-\log Q_0(2t)=o(t).
\]
Assume \(B_l(s)=e^{cs}G(s)Q_l(s)\exp(o(t))\) with \(c\) independent of length and sector and \(G>0\) common, \(2\log G(t)-\log G(2t)=o(t)\). Then
\[
 \log\|A_0\|-\log\|A_1\|=m+o(a).
\]

## Why it works

**CHECKED.** The mass terms cancel under doubling, so both parity defects are \(o(t)\). For \(x_i\) eigenvalues divided by the norm, \(1\le\sum x_i^{2n}\le\sum x_i^n\). Hence \(0\le\log(B_l(t)/\|A_l\|^n)\le2\log B_l(t)-\log B_l(2t)\). Subtract and divide by \(n\).

**PROVED · How to reach the premise.** A commuting involution makes the two traces half the sum and difference of periodic and twisted integrals. The source adds a lifted Gaussian circle to the Wilson *spin* model so the regulator can be compared to Brownian \(U(2)\) loops. On terminal rectangles choose \(w\asymp\beta\log^2\beta,\ t\asymp\sqrt\beta\log^4\beta\). An \(e^{-c\beta}\) absolute error relative to the big trace resolves a ratio at least \(e^{-Ct}\). Temporal winding costs \(c\beta w/t\gg t\). Spatial winding only costs \(c\beta t/w\to\infty\), so bound the *change* under a spatial twist separately by \(Ce^{-cw}\) relative to the big trace using positive coefficients and exchanged axes. The zero-winding determinant costs \(O(1+w/t+\log\beta)=o(t)\) after doubling.

In the auxiliary calculation, the two parity maxima share a dressed bulk energy. Pair centers are midpoints in the integrated counting coordinate. Clipping the dressed energy at its two zeros bounds the sum from above, and rounding the integrated density supplies a competing particle number in each parity. The remaining \(O(1/W)\) quadrature error is smaller than the unpaired cost at the selected circumference \(W\). Changing fugacity by \(e^{\pm1/b}\) traps the maximizing density by two pressure secants. Helicity comparison, separately at fixed volume, gives \(\beta-b=1/4-(1+\log2)/(2\pi)+o(1)\). Thus \(32\sqrt2\,\sqrt b e^{-\pi b}\) acquires the prefactor \(32e^{\pi/4-1/2}\) in Wilson units.

## Limits

**CITED** sharp-order Wilson estimates from the earlier O(4) paper. The absolute comparison must resolve the small sector *after subtraction*. I did not check the Bethe root continuation, half-line solution, all winding bounds, or matching estimates. The conclusion concerns sector norms. Identifying a full gap needs the [sector argument](sector-pairing.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested, downstream.** Test the neutral electric projection using averaged twists at two lengths. First bound the excited *neutral* trace with multiplicities. Small odd flux alone allows arbitrarily many neutral excitations. A centerless group gives no such decomposition.
