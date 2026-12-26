---
name: Angular cancellation on low spectral bands
does: A reversal law and a growing annulus improve the decay exponent of a two-angle difference by twice the fractional spin.
use_when: Long products damp high energies while low energies retain a phase that can be subtracted.
kind: decay-and-gaps
field: Six-vertex transfer operators
status: proved
checked: Codex, checked the Laurent exponents, both sign cases and the shell sum by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Square-lattice-FK-interfaces-and-nested-loops-for-1-leq-q-lt-4-September-23-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Square-lattice-FK-interfaces-and-nested-loops-for-1-leq-q-lt-4-September-23-2026/build/sections/angular.tex#L697 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/build/sections/angular.tex#L605
found: 2026-12-22
---

## Statement

**PROVED** (operator step, with the analytic inputs made explicit). Fix \(0<\rho\le1/3,\ \tau=\pm1\). Let \(E_i(s)=1_{[0,s]}(H_i)\) for nonnegative self-adjoint input/output energies \(H_i\), \(i=1,2\). On each low band split into two fixed signs. For every sufficiently small \(s>0\) suppose:

- On the unit right semicircle \(w=e^{ix}\), rows \(P_i(w)\) preserve the bands and signs and act there as \(\sigma I+O(s)\) on sign \(\sigma\). The marker \(M(w)\) and rows are uniformly bounded.
- \(M_s=E_2(s)ME_1(s)\) extends holomorphically to \(As<|w|<1/(As)\), with \(\|M_s(w)\|\le C|w|^{\tau\rho}\), and on that semicircle \(M_s(-w)=-P_2(w)^{-1}M_s(w)P_1(w)^{-1}\) using the restricted inverses. Constants are uniform.

Set \(N=MP_1+P_2M\), assuming the rows commute with the spectral projections. Between the two low bands, \(N(w)=O(s^{1-\rho})\) and
\[
 N(w)-(w/v)^\tau N(v)=O(s^{1+\rho})
\]
for both arguments on the semicircle. Replace the two projections by exterior products \(B_2,B_1\) with \(\|B_2 1_{[u,\infty)}(H_2)\|,\|1_{[u,\infty)}(H_1)B_1\|\le C e^{-cnu}\) for \(0\le u\le u_0\), fixed \(u_0>0,\ n\ge1\). The same bounds then hold with \(s=1/n\) up to constants.

## Why it works

**CHECKED.** At the two radii \(2As,(2As)^{-1}\), Cauchy gives coefficient bound \(C(2As)^{|j-\tau\rho|}\). Total size is \(O(s^\rho)\). On equal signs reversal makes the even part \(O(s^{1+\rho})\). The nearest odd index is \(\tau\), the next distance \(1+\rho\). Opposite signs cancel directly in \(N\). Subtract the surviving monomial with its phase. For shell pairs with maximum index \(j\) starting at \(1/n\), the large-shell contribution is bounded by \(C(j+1)n^{-b}2^{jb}e^{-c'2^j}\) for either exponent \(b\). Beyond a fixed threshold use the unrestricted bound.

**PROVED** in the paper using **CITED** inner function factorization. The key to the growing annulus is that zeros \(a\) in a fixed cone \(\Re a\ge c|a|\) each cost at least a constant times \(\min(|a|,1/|a|)\) in \(-\log|f(1)|\). A small budget forces them to the ends. Reversal continues the compressed marker across the boundary.

## Limits

Uniform analytic continuation, zero exclusion, reversal and compatible norms are substantial hypotheses. I did not check their full lattice construction. The gain is a power in a selected difference. It leaves other channels untouched.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested, low priority.** First exhibit a continuous family of compatible Wilson transfer operators with the reversal identity. Ordinary discrete axis rotations supply no such family. Even perfect cancellation on one insertion leaves the positive trace uncontrolled.
- **ARGUED · Self-avoiding walk conformal invariance (2026-12-22), untested.** Look for a surviving odd mode in an integrable loop regularization. Check for norm blowup as loop fugacity goes to zero.
