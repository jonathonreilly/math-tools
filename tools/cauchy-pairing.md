---
name: Cauchy mass pairing at a prescribed displacement
does: Find two low-cost frequencies with an exact difference from just one Cauchy-weighted cost integral.
use_when: Separate good sets need not intersect after translation and the available constant matters.
kind: construction
field: Harmonic analysis
status: proved
checked: CHECKED here by the odd-parity dual cover, Fourier normalization and integration. No numerical phase table relied upon.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-quasipolynomial-time-trace-reconstruction-October-5-2026/uniform-trace-reconstruction.pdf §3 Cauchy matching and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-latest-anchor-induction-with-spectrally-compact-masks-for-worst-case-trace-reconstruction-October-5-2026/paper.pdf Weighted phase step, residue-chain cover
found: 2026-12-22
---

## Statement

PROVED · Let \(w(x)=1/(\pi(1+x^2))\) and \(r\ge0\). There is a positive measure on \(\{(x,y):x-y=r\}\) whose two marginals **together** are dominated by \(w\,dx\) and whose mass is
\[
 M(r)=\tfrac12-\tfrac2\pi\arctan(e^{-\pi/r})\quad(r>0),\qquad M(0)=1/2.
\]
Consequently if \(L\ge0\) is measurable with \(\int Lw\le E<\infty\), some such pair satisfies \(L(x)+L(y)\le E/M(r)\). Requiring both points in a Borel set of Cauchy mass \(1-\delta\) replaces the denominator by \(M(r)-\delta\) when positive. Translate and rescale to handle other locations and widths.

## Why it works

PROVED · For \(r>0\), decompose into chains \(v+jr,\ -r/2\le v<r/2\). Starting at either infinite tail, put \(\sum_{m\ge0}(-1)^m w(v+(j+m)r)\) on the inward edge at \(j\ge1\), and use the reflected formula on the left. Monotonicity makes these amounts nonnegative. Each noncentral vertex is exhausted. The unused central amount is
\[
 R(v)=\sum_{j\in\mathbb Z}(-1)^jw(v+jr)
 =\frac2r\operatorname{Re}\frac{\tau e^{i\pi v/r}}{1-\tau^2e^{2i\pi v/r}},\qquad \tau=e^{-\pi/r}.
\]
The cosine has nonnegative sign here. Orient larger coordinate first and integrate in \(v\). At zero displacement use half the density on the diagonal.

CHECKED · Subtracting the two period-\(2r\) sums of \(w\) leaves only odd Fourier modes, giving the factor \(2/r\) from \(\widehat w(\xi)=e^{-|\xi|}\) in angular frequency. Integration gives \(4\arctan(\tau)/\pi\) unused. The result is optimal. Every pair at distance \(r\) uses one odd vertex of the centered chains, and the construction exhausts all odd vertices. Their total mass bounds any competitor. This is the continuous dual of the second paper's discrete parity argument.

## Limits

This is a subcoupling. For a large shift \(M(r)\) tends to zero. The same good pair need not serve several shifts.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct seed estimate. A log-integrable spectral deficit could give matched Euclidean frequencies for a test observable, but the same pairing is available for U(1). Without a selective input the test fails.
- Fourier phase retrieval (2026-12-22) · ARGUED · Use the exact loss to propagate phase differences across spectral zeros with a weighted log-amplitude budget. Untested.
