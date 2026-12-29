---
name: Product correlation by mixed rectangle descent
does: Turn a large Gowers norm on two coprime factors into correlation with a separated function.
use_when: One factor has bounded exponent while no bound on the other is affordable.
kind: bound
field: Higher-order Fourier analysis
status: proved
checked: CHECKED by Codex on the energy exponent, tensor trick and equal-torsion obstruction
source: https://hexagonmath.org/2612.09560v1 pp. 2 and 11–14, Theorem 1.1, Lemmas 4.1–4.5
found: 2026-12-28
---

## Statement

**PROVED.** For finite abelian groups \(A,B\), \(m\ge1\) with \(mA=0\) and \(m\) acting injectively on \(B\), take \(f:A\times B\to\mathbb C\) of modulus at most one. For integer \(s\ge2\), \(\|f\|_{U^s}\ge\delta>0\) implies
\[
 |\mathbb E f(x,y)u(x)v(y)|\ge\delta^{2^s K^{s-2}},\qquad
 K=\min(40m+45,240(1+\lfloor\log_2 m\rfloor))
\]
for some \(|u|,|v|\le1\). Averages are uniform, \(U^s\) the \(2^s\)-th root of the mean alternating-conjugate cube product over base and \(s\) increments.

## Why it works

**PROVED.** For \(g\) bounded by one, let \(R(a,t)\) average the mixed second multiplicative derivative over the base, \(Z=ER,\ \rho=E|R|^2\). Fourier expansion in \(t\) has nonnegative weights of total at most one. Select a largest weight for each \(a\) and keep those \(\ge\rho/2\). Expanding the same rectangle in \(a\) and using the fourth moment gives graph energy \(\ge(\rho/2)^4|A|^3\). A repeated frequency from the [large-fiber bound](torsion-fiber.md) contributes a lower bound on \(Z\). Indeed \(E_a R(a,t)=E_y|E_x g(x,y)\overline{g(x,y+t)}|^2\ge0\), so every Fourier coefficient of this average is bounded in modulus by its constant coefficient \(Z\).

**CHECKED.** With \(d=\min(m+1,3+6\lfloor\log_2m\rfloor)\) the fiber gain times \(\rho/2\) gives \(Z\ge2^{-64d-8}\rho^{40d+5}\). Both sides tensorize apart from the constant. Take roots on powers. Restrict two cube directions to opposite factors by conditional Cauchy–Schwarz. Apply \(\rho^K\le Z\) to the remaining derivatives and average by Jensen for each descent. Fixing a corner of the final rectangle gives the separated test.

## Limits

The common-frequency comparison uses positivity in the other Fourier direction. I did not check the full inverse transfer. For \(A=B=\mathbb F_2^n\), \((-1)^{x\cdot y}\) has \(U^3=1\) but product correlation at most \(2^{-n/2}\) by Parseval.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Even two binary center sectors admit that obstruction. The continuous noncommuting sector lacks the Fourier decomposition assumed here.
