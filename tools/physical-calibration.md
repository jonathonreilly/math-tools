---
name: Calibrating a two-scale expansion on a smaller physical grid
does: Replace an excessive aspect-ratio loss in asymptotic coefficients by a bound measured where the observable is positive.
use_when: A finite power and log expansion is sharp in one size but has poor uniformity in a second parameter.
kind: multiscale
field: Asymptotic analysis of lattice models
status: proved
checked: Codex checked interpolation after rounding and the remainder exponents. The long-circle expansion is an input.
source: 237.06 two-scale expansion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/09.tex#L83-L107 · 237.06 physical interpolation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cylinder-amplitudes-and-logarithmic-bridge-length-windows-on-the-honeycomb-lattice-September-26-2026/build/sections/09.tex#L419-L493
found: 2026-12-22
---

## Statement

**PROVED** (the interpolation step). Let \(K\ge1\), \(m_0=K^{1/4}\), and on each of finitely many compatible congruence classes suppose
\[
 G(m,\theta)=\sum_{\gamma,j}a_{\gamma j}(K,\theta)m^{-\gamma}(\log m)^j
 +O_J(K^C m^{-J}).
\]
Take a fixed finite list for an accuracy \(J>\max(3/2,4C+1)\), \(\gamma\ge3/2\), \(j\) nonnegative integers and \(j=0\) at equality. Coefficients are holomorphic and \(O_J(K^C)\) on a fixed complex neighborhood of a compact real interval. Assume the expansion at targets and calibration nodes. At sizes \(m'\) within bounded rounding of fixed multiples of \(m_0\), assume the same class admits arbitrarily many **fixed** neighboring grid nodes within \(O_A(1/m')\) of the target angle, spaced comparably to \(1/m'\), and there \(|G|\le C'(Km')^{-1/6}\). Then on physical targets \(m\ge m_0\)
\[
 (Km)^{1/6}|G(m,\theta)|\lesssim m^{-4/3}K^{1/3}.
\]
For bounded \(K\) the expansion itself suffices.

## Why it works

**CHECKED** At calibration sizes the allowed error \(K^{C-J/4}\) is smaller than \(K^{-5/24}\). Interpolate the finite sum in angle using \(A\) nearby points on one side if needed. Cauchy bounds give error \(O_J(K^C(1+\log m_0)^{O_J(1)}m_0^{-A})\), negligible for large fixed \(A\). For \(u=\log(m/m_0)\) expand in \(e^{-\gamma u}u^j\), completing any missing lower degrees. Linear independence supplies finitely many fixed sample \(u\)'s with invertible evaluation matrix. Rounding changes them by \(O(1/m_0)\). After inversion all shifted coefficients are \(O((Km_0)^{-1/6})\). The slowest rate has no log, giving decay \(e^{-3u/2}\) without loss. Rescaling gives \(m_0^{4/3}=K^{1/3}\). The relative remainder is at most \(O_J(K^{C+5/24-J/4})\).

## Limits

These are exact values or proven bounds on an expanding calibration grid. A few fixed-size samples cannot replace them. If the cost exponent \(C\) grows with accuracy, check that some \(J\) still clears the threshold. Changing phase class or allowing coalescing rates can destroy stability of inversion.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. Try this on a common bulk-subtracted finite-size expansion of the rectangular defect with a fixed list of rates and rigorous smaller-scale bounds. First test for an unremoved zero-rate term and whether the ratio cost grows with expansion order. A constant \(O(1)\) calibration alone leaves the target \(1/100\) open.
