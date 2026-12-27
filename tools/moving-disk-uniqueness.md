---
name: Uniqueness from superexponential decay on moving disks
does: Force a harmonic discrepancy to vanish by changing its representation separately on each distant disk.
use_when: A common difference is unchanged by removing finitely many terms and each remaining term becomes much smaller far to the right.
kind: rigidity
field: Complex analysis and arithmetic geometry
status: proved
checked: Codex checked the annulus exponent, derivative normalization, connected-domain extension and exponential counterexample. The long-window nuclear estimates are not independently verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/build/main.tex#L2216-L2373 (Synthetic IV, §§7, 11 and 25, application lines 3760–3908, 13512–13916)
found: 2026-12-27
---

## Statement

**PROVED** in Synthetic IV. Set \(\phi(t)=t-1+\sqrt{1+t}-\sqrt2\) with the principal root, \(U=\phi(\Re t>s)\), \(s\ge1/2\). Let \(h\) be real harmonic on \(U\) with
\(\int_{U\cap D(0,R)}|h|\,dA\le C(1+R)^M\).
For each \(0<\beta<1\), either \(h=0\) or some \(C_h>0\) gives
\[
 \fint_{D(T,\beta T)} |h|\,dA\ge e^{-C_h T}
\]
for every sufficiently large real \(T\). The same proof works on a right half-plane. In particular if \(h=F_S-G_S\) almost everywhere for every allowed finite omission set \(S\), it suffices for each \(a>0\) to find arbitrarily large \(T\) and a choice \(S(T)\) for which the absolute mean is below \(e^{-aT}\). Growth may be checked with one fixed \(S\).

## Why it works

**CHECKED.** For nonconstant \(h\), compose \(\partial_z h\) with \(\phi(t+s+2)\) and divide by \(C_0(1+t)^m\) to get a nonzero holomorphic \(g\) bounded by one on \(\Re t>0\). The difference quotient of \(\phi\) has real part at least one. Interior disks of fixed radius fit, so the harmonic derivative estimate and polynomial area growth allow this normalization.

Let \(M_T=\sup_{D(T,\eta T)}|g|\), \(\eta=\beta/4\). The change \(w=(t-T)/(t+T)\) takes the half-plane to the unit disk. The circle \(|w|=\eta/4=\rho\) pulls back inside that moving disk. In the annulus,
\(\log|g(t)|\le(\log|w|/\log\rho)\log M_T\).
At fixed \(t_0\) with \(g(t_0)\ne0\), \(T\log|w(t_0)|\to-2\Re t_0\). Hence \(M_T\ge e^{-C'T}\). The image of the small disk lies inside \(D(T,\beta T/2)\) because the chart displacement is \(O(\sqrt T)\). A derivative estimate at radius \(\beta T/2\) bounds \(M_T\) by a constant times the larger absolute mean divided by \(T\). Constants are immediate.

**PROVED** §§8–11 compare local return determinants \(1-p^{-z}F_p\) with Euler deletion. The increments cancel exactly, so one may remove primes through \(e^{100T}\) and one extra with log in \([150T,160T]\). On \(D(T,T/4)\) the remaining Euler logarithm is \(O(e^{-cT^2})\). §25 switches presentations at degree \(\lfloor B_0T\rfloor\). Low degrees use delay proportional to \(T\) and subquadratic cost. High degrees use a rank factor \(2^{-n}\), choosing \(B_0\) after the desired decay rate. The potentials agree because they measure the same disk cohomology with the same normalization.

## Limits

**CHECKED.** \(\Re e^{-z}\) satisfies the growth bound and decays exponentially on these disks. Even fixing the value at zero allows \(\Re(e^{-2z}-e^{-z})\). Smallness on the real ray alone misses \(\Im e^{-z}\). Each disk must test the *same* discrepancy. **CITED** Synthetic II supplies determinant and disk-length theory, III supplies the common realizations, and the elliptic BSD companion supplies the chart and harmonicity input. Extending a log modulus through a connected overlap fixes no phase without another condition.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), priority test, open.** Compare two representations of the bulk-subtracted pressure at fixed cutoff. Try deleting short contributions with exactly matching increments on both sides. First measure the signed zero divisor of \(Z_D^{16}/Z_{2D}\) in the proposed complex coupling domain. An unmatched zero or pole destroys harmonicity there. Next try a surviving term \(e^{-cT}\), which defeats uniqueness at a fixed rate. A successful identity still needs a uniform residual estimate distinguishing SU(2) from the photon.
- **ARGUED · Hasse–Weil conjecture, open.** Calibrate a candidate determinant in the convergence region by local deletion before pursuing global continuation.
