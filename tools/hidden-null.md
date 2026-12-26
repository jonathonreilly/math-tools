---
name: A single null direction hidden by rectangular zero modes
does: A vanishing fraction of exceptional singular slots separates two pressures with the same limiting output spectral measure.
use_when: A proposed universality proof controls empirical spectra but discards multiplicity at an edge.
kind: counterexample
field: Random spherical integrals
status: proved
checked: CHECKED by Codex — recomputed the net loss and null-cap entropy, including the factor M/N. No simulation used.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L1244-L1267 Appendix, examples delimiting the hypotheses
found: 2026-12-22
---

## Statement

**PROVED.** Take \(M=1000N\), Haar left and right singular frames and \(f(z)=-c\min(z^2,1)\), \(c\ge1\). On alternating sizes set all \(N\) singular slots to \(\sqrt{1000}\) or replace just one by zero. The empirical law of \(AA^T\) tends to \(0.999\delta_0+0.001\delta_{1000}\), with all its eigenvalues in that support. Yet for \(\sigma\) uniform probability on the sphere of radius \(\sqrt N\),
\[
 F=N^{-1}\log\int e^{\sum_{r=1}^M f((Ax)_r)}d\sigma(x)
\]
is at most \(-12.5c\) with probability tending to one on full-rank sizes, while on singular sizes \(\liminf F\ge-\tfrac12\log160-6.25c>-12.5c\).

## Why it works

**CHECKED.** For fixed unit input \(u\) and a Haar isometry \(U\), \(\sqrt M Uu\) has the law of a standard Gaussian vector divided by its root mean square. Except with probability at most \(2e^{-M/80}\), at least \(M/20\) entries before normalization have absolute value in \([1,2]\), and the mean square is at most 2. This follows by the binomial lower tail with success probability above \(1/10\) and the chi-square upper tail. The average clipped square is then at least \(1/40\). Its Lipschitz constant in \(u\) is at most 2 by Cauchy–Schwarz. A \(1/160\)-net costs \(321^N\), less than the exponential gain, leaving \(1/80\) uniformly.

With a null direction the squared fraction outside it has beta law \(((N-1)/2,1/2)\). The event that this fraction is at most \(v\in(0,1)\) costs \((\log v)/2\) per dimension in log probability, by integrating its density up to \(v\). The clipped average is then at most \(v\). Choose \(v=1/160\).

## Limits

**CHECKED.** This exploits forced zero eigenvalues on the larger side. In the list of \(N\) actual singular slots the exceptional zero is a lower outlier. Thus the example respects neither two-sided slot control nor an assumption of invertibility.

## Tried on

- **ARGUED · SU(2) (2026-12-22), worked as a falsifier of a density-only inference.** Add one extra eigenvalue 1 to a normalized positive transfer spectrum with one eigenvalue 1 and all remaining eigenvalues zero. The empirical measures still approach the same limit as dimension grows. The log trace of every positive power changes by \(\log2\). This toy test requires explicit control of multiplicity or trace tails. It is not a Wilson counterexample.
