---
name: Arcsine moment test for a truncated Hilbert transform
does: Exclude a finite-dimensional local nullspace by converting input moments into extra orthogonality of its transform.
use_when: A compactly supported derivative has a Hilbert transform satisfying a low-order ODE inside its support.
kind: rigidity
field: Spectral geometry
status: proved
checked: CHECKED by Codex by polynomial division and counting sign changes
source: https://mathpreprints.org/CSDQB.DKBWF/ v1 §3 pp. 4–5 especially (3.2)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(R>0,\ n\ge0\) integer, \(b\) real in \(H^{1/2}(\mathbb R)\) supported on \([-R,R]\), with moments of orders \(0,\ldots,n-1\) zero. Write \(h=(\mathrm{pv}\,1/x)*b/\pi\). If on the open interval \(h=ce^x+e^{2x}p(x)\), with \(\deg p<n\) (zero if \(n=0\)), then \(b=0\).

## Why it works

**CHECKED.** Put \(A(x)=(R^2-x^2)^{-1/2}\) on the interval and zero elsewhere. Polynomial division of the Cauchy transform of \(x^jA/\pi\) gives \(z^j/\sqrt{z^2-R^2}+Q_j(z)\), with \(Q_0=0\) and leading term \(-z^{j-1}\) otherwise. Take the real boundary value and use skew symmetry to get \(\int h x^j A=-\int b Q_j\). Regularize at positive imaginary height. On the interval the absolute bound is \(C_j(1+A)\), integrable against \(b\in L^4\), and the regularized transform converges in \(L^4\). Thus the first \(n+1\) weighted moments vanish. Unless zero, \(ce^{-x}+p\) has at most \(n\) zeros by repeated Rolle. A polynomial changing sign exactly there at the sign changes contradicts those moments. Now all \(Q_j\) pair to zero with \(b\), and they span the polynomials.

## Limits

Endpoint control matters since the arcsine weight is singular. The paper uses a different causal inverse in odd transverse dimensions. I did not recheck the whole variational or geometric reduction.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** There is no available finite oscillation bound on the transfer spectrum.
- Pólya's conjecture for general domains (2026-12-26) — **ARGUED, open.** Check whether a new section shape preserves both compact support of the variation and a finite sign-change bound.
