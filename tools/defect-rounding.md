---
name: Fourier rounding paid by total radial defect
does: Round coefficients to one of two opposite prescribed phases with a uniform error controlled by the missing modulus.
use_when: Many coefficients are near the unit circle in aggregate and an error of order the square root of the length is too large.
kind: bound
field: Discrepancy theory
status: proved
checked: CHECKED by Codex, mass monotonicity, summation and grid interpolation
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ultraflat-real-Littlewood-polynomials-October-5-2026/ultraflat-real-littlewood-polynomials.pdf §3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nearly-minimal-maxima-and-positive-minima-of-Littlewood-polynomials-October-5-2026/littlewood-lower-envelope.pdf §6 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Asymptotically-minimal-maxima-of-real-Littlewood-polynomials-September-23-2026/paper.pdf §6
found: 2026-12-26
---

## Statement

**PROVED** Let \(n\ge1,\ Z_j=d_j|Z_j|,\ |Z_j|\le1,\ |d_j|=1\) on \(n\) consecutive integers, with \(d_j=1\) whenever \(Z_j=0\). Write \(e(t)=\exp(2\pi it)\), \(\mu=\sum(1-|Z_j|)/2\). There are \(\eta_j=\pm d_j\), with at most \(\mu\) negative choices, such that
\[
 \sup_t\left|\sum_j(\eta_j-Z_j)e(jt)\right|
 \le C(1+\sqrt{\mu\log(80n/\mu)}).
\]
The constant is absolute. At zero defect choose the input unchanged. The sign count follows from the construction.

## Why it works

**CHECKED** Remove a common frequency shift. Use real and imaginary evaluation rows of \(d_je(jt)\) at \(20n\) equally spaced points. The real discrepancy input for \(s\) active columns and \(R=40n\) rows in \([-1,1]\) is \(C\sqrt{s\log(2R/s)}\), derived by repeated halving from CITED Lovett–Meka in the earlier manuscripts.

Round \(p_j=(1-|Z_j|)/2\) down to a binary grid of mesh \(\le1/n\), at row cost at most one. At mesh \(2^{-h}\) move odd numerators by \(\pm1\) using the discrepancy signs. A simultaneous sign flip makes their sum nonpositive. Thus the mass stays below \(\mu\) and at most \(\min(n,2^h\mu)\) entries move. Monotonicity of \(s\log(80n/s)\) up to \(n\) bounds this step by \(C2^{-h/2}\sqrt{\mu\log(80n/\mu)}\). Sum and return \(d_j(1-2p'_j)\). Cauchy's estimate on radius \(1/n\) disks gives angular derivative at most \(2\pi en\) times the supremum. The grid costs at most a factor \((1-\pi e/20)^{-1}\).

## Limits

**CHECKED** For \(\mu=o(n)\) the error is \(o(\sqrt n)\). For \(\mu\asymp n\) this gain disappears. With sparse, widely separated frequencies grid size depends on bandwidth. The partial coloring theorem was not reverified.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use seen. A uniform additive Fourier error need not control a logarithmic partition ratio with exponentially small denominator.
- **ARGUED** Binary peak sidelobe minimization (2026-12-26) · Untested. Test whether a fractional design with low autocorrelation has defect \(o(n)\) and whether one can bound the quadratic rounding remainder at each shift.
