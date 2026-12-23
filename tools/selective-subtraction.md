---
name: Selective subtraction of surviving Fourier modes
does: Cancels sparse error modes with total coefficient cost controlled by survival probabilities.
use_when: An average kills most modes and any survivor leaves a detectable label.
kind: algebraic
field: Harmonic analysis and quantum circuits
status: proved
checked: Codex checked the character projection and total weight estimate
source: https://hexagonmath.org/2612.05861v1 Appendix D.2–D.3, equations (D5)–(D8), pp. 19–21
found: 2026-12-22
---

## Statement

PROVED in the circuit setting · CHECKED abstraction. On a finite abelian group let \(T_\omega\) be random sup-norm contractions preserving constants. Let \(P_g\) be contractions acting by zero or one on each character and killing constants. For a chosen set of nonconstant characters assume that for every \(\omega\) each \(\chi\) with \(T_\omega\chi\ne0\) is kept by exactly one \(P_g\) among those with event \(A_g(\omega)\) true. Then
\[
 R=E_\omega[T_\omega(I-\sum_g1_{A_g}P_g)]
\]
returns the constant coefficient on their span plus constants and has norm at most \(1+\sum_g\Pr(A_g)\). An omitted sup-norm tail \(\delta\) thus perturbs this answer by at most \(\delta(1+\sum_g\Pr(A_g))\).

## Why it works

CHECKED · Work first at fixed \(\omega\). A killed character stays killed after any projection, and a survivor is subtracted once. Bound cost only after this cancellation. On \((\mathbb Z/2^s)^m\), to select a frequency \(d\equiv 2^j\ell\bmod 2^{j+1}\) with nonzero binary \(\ell,\ 0\le j<s\), average translation by uniform \(z\) divisible by \(2^{s-j-1}\), weighted by \(\exp(-2\pi i\,2^j\ell\cdot z/2^s)\). Orthogonality gives the claimed selector. The paper makes survival imply a low-weight outcome on independent bits. For \(h\) bits the cost per label is at most \(2^{-h}\sum_{i\le t}\binom hi\) if weight must be at most \(t\).

## Limits

One must sum the probabilities over labels. A tiny per-label cost can still be too large. I did not check construction of the encoder, implementation of imperfect selectors or final gate count.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Apply to center twists as a diagnostic of sparse winding contributions. A neutral contribution survives all such projections, so this cannot handle the full defect unless that part has a separate bound.
