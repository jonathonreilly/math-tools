---
name: Phase increments from pairs with unrelated starting points
does: Control a single Fourier discrepancy from products of two to four coefficients with total frequency at most one.
use_when: A nonvanishing adjacent-frequency path is unavailable but good pairs exist at every intermediate separation.
kind: rigidity
field: Fourier analysis
status: proved
checked: CHECKED here by an explicit version with arbitrary nonzero amplitude floors. The paper's parameter table and asymptotic schedule were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-latest-anchor-induction-with-spectrally-compact-masks-for-worst-case-trace-reconstruction-October-5-2026/paper.pdf Weighted phase step, final pair, triple and quadruple argument
found: 2026-12-22
---

## Statement

PROVED · The manuscript uses the following argument with exponential amplitude thresholds. CHECKED · Here is a version with explicit abstract parameters. Let \(F,G\) be conjugate-symmetric complex arrays on a finite symmetric set of integers, of modulus at most one. Suppose every product of two, three or four entries with index sum in \(\{-1,0,1\}\) differs between the arrays by at most \(\delta\), repetitions allowed. Fix \(s\ge1\) in the set with both moduli at least \(a>0\). For each \(0\le j\le s\) suppose indices \(e_j,e_j+j\) exist such that both arrays have product of the two moduli at least \(b>0\). Then, with \(M_s=\max(|F_s|,|G_s|)\),
\[
 \frac{|F_s-G_s|}{M_s}
 \le\frac{\delta}{M_s^2}+\pi\delta\left(\frac{s}{b^2}+\frac1{ab}\right).
\]
Consequently a larger observed discrepancy forces a detectable product of nearly zero net frequency.

## Why it works

CHECKED · Write \(U(l)=\arg F_l-\arg G_l\) on the circle where both are nonzero, and \(d_j=U(e_j+j)-U(e_j)\). One has \(d_0=0\). The quadruple
\[
 (e_j+j,-e_j,-e_{j-1}-(j-1),e_{j-1})
\]
has sum one and phase difference \(d_j-d_{j-1}\). Its two moduli exceed or equal \(b^2\). For complex values at distance at most \(\delta\) and moduli at least \(v\), radial normalization and the unit-circle chord bound give angular distance at most \(\pi\delta/v\). Telescope and use the triple \((e_s+s,-e_s,-s)\) to compare \(d_s\) with \(U(s)\). The pair \((s,-s)\) bounds the squared-modulus error, giving the first term.

## Limits

No unwrapping is required but the index sums are ordinary integers. The allowed sum one breaks exact translation symmetry. With only sum zero the conclusion is false by multiplying each coefficient by \(e^{il\theta}\). The separate [Cauchy pairing](cauchy-pairing.md) argument is one way to find pairs with log-amplitude control.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use. Gauge invariance may forbid a nonzero net label, and SU(2) representation products are not scalar phase addition. The translation example kills a zero-sum-only substitution.
- Bispectrum inversion with missing bands (2026-12-22) · ARGUED · Check whether fourth-order products bridge a missing reference frequency at every displacement. Untested.
