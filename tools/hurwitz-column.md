---
name: An explicit resolvent column after two Taylor subtractions
does: Solve the second boundary forcing of a continued-fraction transfer operator without inverting the full matrix.
use_when: An inverse-branch sum is too slow but its first two Taylor coefficients can be evaluated exactly.
kind: algebraic
field: Dynamical zeta functions
status: proved
checked: CHECKED by Codex by direct telescoping in a convergence half-plane and continuation of this single identity.
source: https://doi.org/10.5281/zenodo.25645650 §2 and the boundary block on PDF pp. 23–24. Qualifications on p. 27.
found: 2026-12-28
---

## Statement

**PROVED** for the explicit column only. Take \(\Re s>-1/2,\ s\ne0,\ z\in[0,1]\). For functions \(f\) smooth near zero and continuous on this interval define, with \(y=n+z\),
\[
 B_s f(z)=\sum_{n\ge1}y^{-2s}\big[f(1/y)-f(0)-f'(0)/y\big].
\]
Put \(a=2s+1,\ v(z)=\zeta(a,1+z)\) (Hurwitz zeta by continuation). Then
\[
 x(z)=\frac{z-1}{(a-1)(1+z)^a},\quad
 (I-B_s)x=v,\qquad (x(0),x'(0))=(-1/(2s),1+1/s).
\]
If \(I-B_s\) is invertible on a specified function space containing these functions with the two evaluation maps, this gives the second column of the boundary resolvent matrix.

## Why it works

**CHECKED.** For \(p=(1+z)^{-a},\ q=zp\), the summand for \(B_s q\) is \((y+1)^{-a}-y^{-a}\). For \(B_s p\) it is
\((y+1)^{1-a}-y^{1-a}-(y+1)^{-a}+ay^{-a}\).
Sum first for \(\Re a>1\). Thus \((I-B_s)q=(1+z)^{1-a}\) and \((I-B_s)p=(1+z)^{1-a}-(a-1)v\). Subtract and divide. On compact subsets of the stated half-plane the Taylor remainder gives normal convergence, extending the identity.

## Limits

No inverse, determinant nonvanishing, or identity for the other column follows. A power-basis reproduction test is to evaluate the residual on \(p,q\) separately. The paper's finite collocation and branch observations cannot certify the needed continuum statements.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No apparent use. There is no corresponding scalar inverse-branch recurrence in the Wilson integrals here.
- Riemann hypothesis (2026-12-28), ARGUED. This removes one column from a proposed reduction. It neither pins zeros to a line nor resolves the other column. A singular bulk inverse invalidates the reduction at that parameter.
