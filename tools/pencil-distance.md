---
name: Pair contraction for a real rational pencil
does: Exclude nontrivial compact return sections in one half-plane from a sign condition on polynomial coefficients.
use_when: Two transported points share a moving real pole and the return is onto only on the candidate section.
kind: rigidity
field: Complex ordinary differential equations
status: proved
checked: CHECKED by Codex by recomputing the logarithmic derivative including the conjugate factor
source: https://hexagonmath.org/2612.09474v1 Theorem 6 pp. 6–8, equation (9)
found: 2026-12-29
---

## Statement

PROVED in the nonreal-section step. Let \(a,b,c,d,f\) be continuous real periodic coefficients with common period T, \(A=aw+b,\ B=dw^2+cw+f,\ H=a(db^2-cab+fa^2)\). Consider \(w'=B/A\). Suppose \(H\le0\) everywhere and negative on an open subinterval. In either open half-plane let a compact set K of initial values have solutions staying in that half-plane with nonzero A for a full period and returning onto K. Then K contains at most one point. The opposite sign uses reversed time and an invertible return.

## Why it works

For distinct solutions set \(D=|w_1-w_2|^2/(\Im w_1\Im w_2)\). Direct differentiation gives
\[
 (\log D)'=H\,\frac{|w_1-\overline{w_2}|^2}{|A(w_1)|^2|A(w_2)|^2}.
\]
For \(a\ne0\) divide into an affine term plus \((H/a^4)/(w+b/a)\). The affine terms cancel. For \(q_j=w_j+b/a\), the difference contributes \(-2\Re(1/(q_1q_2))\) after removing the common coefficient, while the two imaginary parts contribute \(|q_1|^{-2}+|q_2|^{-2}\). Their sum is \(|1/q_1-1/\overline{q_2}|^2\). Substitution gives the formula. The conjugate in its numerator matters. For \(w'=-1/w\) at \(i,2i\) the derivative is \(-9/4\), whereas an unreflected numerator would give \(-1/4\). I verified the bar in the typeset equation.

## Limits

At \(a=0\) the real quadratic flow preserves D. A strict decrease for every distinct pair over a full period contradicts a positive maximum on \(K^2\) by taking preimages. Real-axis crossings require a separate argument.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. A strictly decreasing scalar distance on a compact section does not by itself control an infinite-dimensional transfer spectrum.
