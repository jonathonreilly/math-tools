---
name: "Encoding quadratic constraints in two successive coefficients"
does: "Recover an integral quadratic system and its input using linear tests in a subring, with explicit exponent selection."
use_when: "A multiplicative parameter factors into fixed units but spurious powers or scalar factors survive."
kind: construction
field: "Diophantine geometry"
status: proved
checked: "CHECKED by Codex. Recomputed both jet expansions, the order-three input test and the two arithmetic filters. Earlier local variant retained from the library."
source: "https://hexagonmath.org/2612.07423v1 §2, parameter lemma, subring and specialization at the cusp | https://hexagonmath.org/2612.07420v1 §2 | earlier entry https://hexagonmath.org/2612.08124v1 §§2.1–2.2, https://hexagonmath.org/2612.08127v1 §2, https://hexagonmath.org/2612.08131v1 §2"
found: 2026-12-28
---

## Statement

**PROVED** (07423). Fix \(m\ge1\), integral polynomials \(Q_j(n_1,\ldots,n_m)\) of degree at most two, a prime \(p\), \(q=73^b,\ b\ge1\), and number field \(K\) of degree \(h\) prime to \(p\), with \(h\) odd or \(2^{4h}+5^h<q\). Set \(s_i=4^{i-1}\). Take a power \(d\) of \(p\) greater than \(3s_m\) and distinct powers \(d_i>4d\) of \(p\). Put
\[
 T=qS,\quad J=3+T^d,\quad g=2+J,\quad
 f_i=1+2JT^{s_i}+2J^4T^{d_i-4d},\quad B=\mathcal O_K[S,1/(g\prod f_i)] .
\]
Use coefficients in \(T\) of degree \(<d\) for the expansion modulo \(J^4\) over \(K\). For \(L=k+4\sum_i n_iT^{s_i}\), choose linear functionals \(\lambda_j\) sending \(L^2\) to the degree-two homogenizations \(k^2 Q_j(n/k)\). Coefficients in positions \(0,s_i,2s_i,s_i+s_l\) for \(i<l\) read \(k^2,8kn_i,16n_i^2,32n_i n_l\) respectively.

Take \(A\subset B\) consisting of residues \(\gamma+J^2 a+J^3 b'\) with \(\gamma\in K,\ \lambda_j(a)=0,\ 8[1]b'+4[1]a=q[T]a\). Brackets extract monomial coefficients. Write \(\pi(z)=\gamma\). For \(z\in A\), \(X=a_0+qx,\ Y=b_0+qy,\ c=qz\), with \(a_0,b_0\) the least nonnegative residues of \(9/5,81/5\bmod q\), the solutions in \(A^2\) of
\[
 \mathrm{Res}_U((U-2)^4-YU,\ (U-2)^2(1+c(U-2))-XU)=0
\]
correspond bijectively to integral \(n\) with \(Q_j(n)=0,\ n_1=\pi(z)\). Use \(U=g\prod f_i^{n_i}\), \(t=U-2,\ X=t^2(1+ct)/U,\ Y=t^4/U\).

## Why it works

**CHECKED.** The positive-order parts multiply to zero, so the linear restrictions define a ring. Base four prevents collisions. With \(k=1\) write \(t=JL+J^2 M+O(J^3)\). Negative powers pose no problem and \([1]M=0\). Then
\[
 a=L^2/2,\quad b'=LM+(q\pi(z)/2-1/4)L^3 .
\]
These are the coefficients of \(X\), with \(Y=0\bmod J^4\). Degrees stay below \(d\). The last test is \(4q\pi(z)=4qn_1\). The constant-input version works over any characteristic-zero field with \(q\ne0\). The older auxiliary \(Y=t^3/U+Vt\) also vanishes through order three for \(V=-X\bmod J^4\).

**PROVED** selection of \(U\). Modulo a prime over 73 the common-root algebra satisfies \(U=Y/X^2=5\), giving rank three for the four-dimensional multiplication matrix. A nonzero minor lifts, and determinant zero forces a unique linear common divisor over the fraction field. Normality gives \(U,16/U\in B\), and the same calculation modulo \(q\) gives \(U=5\bmod q\). Eisenstein for \(g\) at five and reciprocal \(f_i\) at two, plus coprime degrees, gives \(U=Cg^k\prod f_i^{n_i}\) with \(C,16/C\in\mathcal O_K\).

**CHECKED** filter. The congruence \(C5^k\equiv5\bmod q\) excludes \(k=0\) by norms, since 5 is nonsquare modulo 73 while \(-1,2\) are squares, or by the size bound. At \(u=C2^k\) the missing first jet of \(Y\) forces \((u-2)^3(3u+2)=0\) because \(L\ne0\bmod J\). The second root is not a unit above 3. Thus \(u=2,\ -3\le k\le1\). The residues of \(2^{1-k}5^k\) in this order are \(34,12,30,2,5\) modulo 73. Only \(k=1\) remains.

## Limits

**PROVED** lower-degree option (07420) for an external integer \(e\ge0\), \(h\) odd and prime to \(p\). Replace \(q\) by 219, \(D=2\cdot3^{12(e+1)}\), \(X=31+qx,\ Y=166+qy\), and impose \(Y^2-X^2Y-DX^3=0\). Use base three \(s_i=3^{i-1}\), \(d>2s_m\), distinct \(d_i>3d\) as powers of \(p\), \(J=149+T^d,\ g=2+J\). Put \(\epsilon_1=3^{12}\), other \(\epsilon_i=1\),
\(f_i=\epsilon_i(1+2JT^{s_i})+2J^3(r_i+T^{d_i-3d})\)
with \(\epsilon_i+2\cdot149^3 r_i\equiv1\bmod q\). Use the same localization formula and require just \(\gamma+J^2 a\bmod J^3,\ \lambda_j(a)=0\). This reads \(n_1=e+1\).

Indeed \(U=D+Y/X,\ X=(U-D)^2/U,\ U\equiv151\bmod q,\ C,D^2/C\) integral. Reduction at 3 gives \(C\) a unit there. Norms modulo 73 force \(k\) odd. The missing linear terms in \(Y=X(U-D)\) and \(X\) force \(C2^k3^{12n_1}=D\). Valuation at 3 fixes \(n_1\), integrality gives \(-1\le k\le1\), and \(k=-1\) would require \(4=25\bmod73\). Now \(X=DJ^2 L^2/4\bmod J^3\). This trades polynomial input for an exponential coefficient. I did not recheck finite generation, the tagged universality consequences or the older papers' global claims.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No use seen. A truncated jet does not control a large-field remainder.

- **Hilbert's tenth problem over the rationals (2026-12-28)** The literal construction fails there. It uses a proper conductor and a restricted group of units.
