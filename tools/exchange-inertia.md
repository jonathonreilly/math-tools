---
name: Both signs on a band by dense exchange factorization
does: Prove injectivity and infinitely many eigenvalues of each sign for an analytic kernel on every positive interval.
use_when: A quadratic Fourier phase couples an even amplitude and its odd companion.
kind: rigidity
field: Spectral theory
status: proved
checked: CHECKED by Codex on the kernel constant, density argument and the endpoint at zero. No quantitative approximation cost checked.
source: https://hexagonmath.org/2612.07503v1 — Bounded-band proposition and appendix on band spectra, first subsection · [TeX 09](../work/09.txt) lines 185, 499
found: 2026-12-27
---

## Statement

PROVED. For \(0\le a<b<\infty\), on \(L^2(a,b)\) the self-adjoint operator with kernel
\[
 -\frac{\sin(u^2-v^2)}{\pi(u-v)}
\]
extended continuously to the diagonal is trace class, has trivial kernel and infinitely many strictly positive and strictly negative eigenvalues.

## Why it works

Use \(Tf(t)=\int_a^b e^{-itu^2}(1,u)^T f(u)\,du,\ -1<t<1\), and let \(J\) exchange the two components. CHECKED. Integrating gives \(-T^*JT/(2\pi)\) since the factor \(u+v\) cancels in the denominator. \(T\) is Hilbert–Schmidt. A vector in \(\ker T^*\) yields \(F(u^2)+uG(u^2)=0\) on the interval for entire Fourier transforms \(F,G\) of its components. Continue to negative \(u\) and split parity, forcing both to vanish. Hence the range is dense. Approximate any finite orthonormal family in either eigenspace of \(J\) closely enough to preserve strict definiteness, then pull back. CITED min–max gives the two infinite ladders.

The first transform component alone is injective by the same continuation and the substitution \(x=u^2\), whose resulting density is integrable even at \(a=0\) because \(f\) is integrable. Injectivity of both maps and invertibility of \(J\) give the kernel assertion.

## Limits

Density provides no uniform bound on preimage cost. The half-line positive trace needs a separate [commutator cancellation](trace-commutator.md).

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. Test an indefinite representation of a proposed positive transfer by checking whether its image misses one exchange eigenspace. Dense range into both signs would refute positivity. No specific representation is supplied.
