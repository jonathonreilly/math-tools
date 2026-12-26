---
name: Nonlinear absorption budget from a diagonal response
does: Turns a low-frequency slope into a weighted nonlinear bound on a whole row or column loss.
use_when: A contractive scattering operator mixes modes but each diagonal response is positive real.
kind: bound
field: Mathematical physics
status: proved
checked: Codex — derived the loss inequality and optimizer, separated the numerical maximum
source: https://hexagonmath.org/2612.08335v1 §3 steps 5–7 and §4 channel optimum
found: 2026-12-26
---

## Statement

PROVED, scalar reduction. Let \(S(x)\) be a measurable contraction on a Hilbert space for a.e. \(x>0\), \(v\) a unit vector. Use either \(e=1-\|Sv\|^2\) or \(e=1-\|S^*v\|^2\). Suppose \(y\) is analytic in the right half-plane, has nonnegative real part, is real on the positive real axis and satisfies \(\limsup_{s\downarrow0}y(s)/s\le C<\infty\). For a.e. \(x>0\) assume
\[
  2 R(x)y(-ix)-1=d(x)\langle v,S(x)v\rangle,\quad
  |d|=1,\quad 0<R(x)<\infty
\]
using boundary values and measurable weights. Then with \(H=1/(x^2 R)\),
\[
 \int H(1-\sqrt{1-e})\,dx\le\pi C,\qquad \int H e\,dx\le2\pi C
\]
on the positive half-line. The spherical application has \(H=|h_\ell^{(1)}|^2,\ C=1/\ell,\ \ell\ge1\).

## Why it works

CITED. The positive-real representation gives \((2/\pi)\int x^{-2}\Re y(-ix)\,dx\le C\) by division by \(s\), monotone convergence and dropping positive singular parts. PROVED. On a real input a passive exterior impedance \(Z\) yields \(Zy^2\le y\), so \(sZ\to\ell\) suffices.

CHECKED. The diagonal modulus is at most \(\sqrt{1-e}\) for either choice. Taking real parts gives \(1-\sqrt{1-e}\le2R\Re y\). For an integrable positive reward \(w\), substitute \(u=1-\sqrt{1-e}\). Maximizing \(w(2u-u^2)-\lambda H u\) gives \(e=[1-(\lambda H/(2w))^2]_+\) for \(\lambda>0\). If this spends the budget it solves the relaxation.

## Limits

ARGUED. The diagonal identity is essential. Separate channel optima need not be jointly realizable. I did not verify Maxwell boundary limits or certify the reported numerical maximum.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed as a support test. A finite inverse-square moment allows atoms of weight \(2^{-3j}\) at \(2^{-j}\) for all \(j\ge1\). It cannot exclude low energies, even before the problem of summing channels.
