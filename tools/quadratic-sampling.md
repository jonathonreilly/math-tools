---
name: Alias-free sampling of a discrete spectrum with one positive probe
does: Recovers character-resolved Fourier coefficients at arbitrary real frequencies from one sequence of translates.
use_when: Only intensities of positive tests are available and the spectral locations are unknown.
kind: other
field: Harmonic analysis
status: proved
checked: CHECKED by hand here including the constant offset, progressions with rational quadratic coefficient and the zero-free probe transform.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/build/main.tex#L8984-L9080 (§13, recovery corollary)
found: 2026-12-27
---

## Statement

**PROVED in §13.** Let \(G\) be finite with irreducible characters \(\chi_\rho\). Take a nonzero nonnegative smooth compactly supported bump \(b\), \(b_s(t)=b(t/s)/s\), \(b_s^*(t)=b_s(-t)\). Use
\[
 k=\int_1^2 b_s*b_s^*\,ds,\quad
 \theta(u)=\int e^{iut}k(t)\,dt,\quad
 a_n=2\pi(n+\sqrt2\,n^2).
\]
Cycle \(h_n\) through all group elements in a fixed order. Suppose the data have the form
\[
 L_n=C+\sum_{\rho,u}m_\rho(u)\theta(u)^2 e^{iua_n}\overline{\chi_\rho(h_n)},
\quad \sum_{\rho,u}|m_\rho(u)|\theta(u)^2\dim\rho<\infty
\]
on countably many pairs, and \(m_{\rm triv}(0)=0\). Then \(C\) is the Cesàro mean, and for every \(\pi,v\),
\[
 m_\pi(v)=\theta(v)^{-2}\lim_{N\to\infty}N^{-1}
 \sum_{n\le N}(L_n-C)e^{-iva_n}\chi_\pi(h_n).
\]

## Why it works

**CHECKED.** The average of \(|\hat b(su)|^2\) over \(1\le s\le2\) is positive. At zero use the positive integral, elsewhere use the identity theorem. On \(n=dj+r\) the quadratic coefficient for a nonzero frequency difference \(w\) is irrational unless \(\sqrt2 w\) is rational. In that exceptional case \(dw+2rd\sqrt2 w\) is irrational. Weyl equidistribution on each progression and absolute summability leave just the matching frequency. Finite character orthogonality does the rest.

**PROVED.** The arithmetic test is \(|G|e^{-t/2}k(t)\) at the identity label plus its rescaled translate at \(h_n\). Set one adjusted width to zero. The length of first cohomology divided by the rectangle normalization equals the spectral energy. Expanding \(\|I+e^{iua}\rho(h)^{-1}\|_{\rm HS}^2/2\) gives the stated measurements after conjugate pairing. **CITED** The Artin paper supplies location and the missing trivial central mode. §13 needs the two-axis Riemann–Roch formula. The sampling lemma by itself needs neither.

## Limits

There is no uniform finite stopping rule or stability when \(\theta(v)\) is small. If the trivial central coefficient is unknown, it is indistinguishable from \(C\). Continuous spectral weight need not be seen by the coefficient limits.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), diagnostic only.** Use exact real-time two-pulse norms of a centered state at fixed finite volume to count its visible atoms without time-grid aliases. A state orthogonal to a light excitation misses it, and an infinite-volume continuum need have no atoms. Euclidean transfer powers do not give these phases directly. Failed as a gap certificate.
