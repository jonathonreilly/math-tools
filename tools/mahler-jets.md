---
name: Bypassing singular Mahler evaluations with jets
does: Moves a specialization at a singular argument to a regular iterate and transfers rational relations between places.
use_when: A denominator vanishes on the orbit but both evaluations lie inside convergent disks.
kind: rigidity
field: Mahler functions and arithmetic dynamics
status: proved
checked: CHECKED by Codex for the jet reduction and telescoping. The regular-point lifting theorem was not audited.
source: https://hexagonmath.org/2612.07636v1 Theorems 1–3, §§3 and 5, pp. 17–20 and 23
found: 2026-12-28
---

## Statement

**PROVED** using the paper's regular-point lifting theorem. Fix prime \(p\), integer \(k\ge2\), and \(f\in\mathbb Q[[z]]\) satisfying \(\sum_{j=0}^m p_j(z)f(z^{k^j})=0\) for rational polynomials not all zero. For rational \(\alpha\ne0\) with \(|\alpha|_v<\min(1,R_v)\) at \(v=p,\infty\), where \(R_v\) are convergence radii, \(f_p(\alpha)=c\in\mathbb Q\) implies \(f_\infty(\alpha)=c\). Rational linear relations also transfer for several series with the same \(k\).

## Why it works

**CHECKED reduction.** For nonzero \(f\) choose a minimal order equation, so \(p_0p_m\ne0\) (if the first term is absent, separate coefficients by exponents modulo \(k\) and reduce the order). Set \(F=(f(z^{k^j}))_{0\le j<m}\), \(F(z)=A(z)F(z^k)\). Choose \(M\) so \(\beta=\alpha^{k^M}\) and its whole forward orbit avoid poles of \(A,A^{-1}\). This is possible since there are finitely many nonzero bad points. Clear the iterated first row as
\(D(z)f(z)=\sum N_j(z)F_j(z^{k^M})\).
For \(\nu=\operatorname{ord}_\alpha D\), differentiate exactly \(\nu\) times. On the left only \(D^{(\nu)}(\alpha) f(\alpha)\) survives. The right is a rational linear form in the derivatives of \(F\) through order \(\nu\) at \(\beta\), identical at both places.

Adjoin 1 and those derivatives as functions. The new system is block triangular with derivative diagonal blocks \((kz^{k-1})^j A(z)\), so \(\beta\) is still regular. **PROVED input, Theorem 1 and Corollary 1.1.** A rational linear relation on the regular \(p\)-adic values lifts to a polynomial-coefficient functional identity specializing to that relation. Evaluate it in the real disk and divide by the nonzero derivative. Use common \(M\) and block sums for several functions.

## Limits

**CHECKED.** In a recurrence \(d_n=a m_{n+1}-b m_n\), summing \(d_n(a/b)^n\) through \(N-1\) gives \(b(m_N(a/b)^N-m_0)\). For \(0<a<b\) integers, \(|a/b|_p<1\), rational \(p\)-integral \(m_n\) and a Mahler digit series convergent as above, the \(p\)-adic limit forces the real normalized orbit to tend to zero. Mere simultaneous convergence without lifting does not license transferring sums. The paper's formalization reports external hypotheses, including algebraic Mahler rationality. No replay here.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen without a finite Mahler system for the scale dependence.
- **Mahler's \(3/2\) problem, PROVED application in §5.** For a positive candidate with every fractional part below \(1/2\), take \(m_n=\lfloor x(3/2)^n\rfloor\). The normalized limit is \(x\), ruling out Mahler digits of the specified kind. The unknown step is showing any such regularity.
