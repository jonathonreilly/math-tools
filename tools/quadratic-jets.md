---
name: Encoding quadratic constraints in two successive coefficients
does: Recover a quadratic system and its input from linear conditions defining a subring.
use_when: A multiplicative parameter factors into fixed units with unknown integer exponents.
kind: construction
field: Diophantine geometry
status: proved
checked: CHECKED by hand the coefficient separation, cross-order test and cancellation in the free coordinate.
source: https://hexagonmath.org/2612.08124v1 §2.1 and §2.2, equations defining A and X | https://hexagonmath.org/2612.08127v1 §2, ring construction and cubic parametrization | https://hexagonmath.org/2612.08131v1 §2, subsections on the joint ring and equations
found: 2026-12-26
---

## Statement

PROVED (local calculation, 08124). Over a characteristic-zero field let \(s_i=4^{i-1}\), \(1\le i\le m\), \(d>3s_m\), \(J=3+T^d\). Work modulo \(J^4\), using coefficients in \(T\) of degree below \(d\). Take integers \(n_i\), \(q\ne0,\ c=qw\), and
\[
 U=(2+J)\prod_i(1+2JT^{s_i}+O(J^4))^{n_i},\quad
 t=U-2,\qquad X=t^2(1+ct)/U .
\]
For any fixed quadratic polynomials \(Q_j\) in the \(n_i\), choose linear forms \(\lambda_j\) with \(\lambda_j((1+4\sum n_iT^{s_i})^2)=Q_j(n)\). Then \(X\) belongs to the subring of
\[
 \gamma+J^2 A+J^3 B,\qquad \gamma\text{ scalar},\quad
 \lambda_j(A)=0,\quad 8B(0)+4A(0)=q[T]A
\]
exactly when all \(Q_j(n)=0\) and \(n_1=w\). Here \(A(0),B(0)\) refer to the coefficient polynomials.

## Why it works

CHECKED. With \(L=1+4\sum n_iT^{s_i}\) one has \(t=JL+J^2M+O(J^3)\) with \(M(0)=0,\ \deg M\le2s_m\), also for negative powers. Thus \(A=L^2/2,\ B=LM+(c/2-1/4)L^3\). The extra equation reads \(4c=4qn_1\). Base four separates singles and unordered pairs including doubles. No reduction by \(J\) affects these terms. Products of the two positive-order parts vanish, so all the linear conditions respect multiplication. For an auxiliary coordinate \(Y=t^3/U+Vt\), setting \(V=-X\bmod J^4\) kills \(Y\) through order three.

## Limits

The recovery of the factorization and the exponent one on \(2+J\) is separate. The paper forces it by a common root modulo 631, a norm congruence and a critical-value test. I did not audit all the global descent claims. 08127 uses just the square with base three and moves the input into a unit constant. 08131 uses a reserved cubic monomial and a relation between orders to keep polynomial input. CITED there are global ring and representation results.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A finite jet at a tuned parameter cannot control the large-field remainder uniformly.
- Hilbert’s tenth problem over the rationals · ARGUED. The construction needs a definable exponent lattice and a proper conductor. The literal construction fails in a field.
