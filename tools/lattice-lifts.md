---
name: Retaining an integral divisor through class division
does: Force labels on a cyclic cover to separate by comparing a divisible class with a lattice of finite divisibility.
use_when: Passing to equivalence classes destroys the obstruction one needs to detect.
kind: algebraic
field: Algebraic geometry
status: proved
checked: CHECKED here by the sign of the local parameter, filtration step and terminal lattice obstruction. Constructive divisor algorithms and external analytic input not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-Polynomial-Factorization-over-Prime-Fields-October-4-2026/Deterministic-Polynomial-Factorization-over-Prime-Fields.pdf §4 Divisions on a cyclic cover, ramification labels, Frobenius and forced separation, used in §8
found: 2026-12-22
---

## Statement

PROVED · Let \(K\) be finite, \(q\) an odd prime different from its characteristic, \(\zeta\in K\) of order \(q\), and \(F\) monic square-free of degree \(N\ge q,\ q\mid N\) with all roots \(x_i\in K\). On the smooth projective model of \(Y^q=F(X)\), let \(P_i=(x_i,0)\), \(I_j\) the points at infinity indexed by \(Y/X^{N/q}=\zeta^j\), and \(\sigma(X,Y)=(X,\zeta Y)\). Set
\[
 J=\operatorname{Pic}^0(C_{\bar K}),\quad
 \Lambda=\operatorname{Div}^0(\{I_j\}),\quad e=I_1-I_0,\quad
 \lambda=1-\sigma,\quad r=v_q(N),\quad m=1+(q-1)r.
\]
Brackets denote divisor class. Over the extension \(k/K\) of degree \(q^r\), all successive geometric choices of \(m-1\) divisions by \(\lambda\) of each \([P_i-I_0]\) have rational divisor representatives. Their final sum \(d_m\) satisfies \(\lambda^m d_m=[Ne]\).

For **any** such \(d_m\) represented over \(k\), set \(d_t=\lambda^{m-t}d_m,\ W_t=Ne/\lambda^{t-1}\) in the class group and lattice respectively. Start at \(t=1\). With \(D_t\) representing \(d_t\) over \(k\), choose
\[
 \operatorname{div}(h)=\lambda D_t-W_t,\qquad \gamma^q=\operatorname{Norm}_{k(C)/k(X)}h.
\]
At each reached stage these choices exist over \(k\). Write \(h(P_i)/\gamma=\zeta^{a_i}\). If all \(v_{P_i}(D_t)-a_i\bmod q\) agree, advance. They must disagree by stage \(m\), independently of the choices.

## Why it works

PROVED · Preserve both objects in
\[
 T_t=\{(d,W):\lambda^t d=[W]\}/\{([W'],\lambda^t W'):W'\in\Lambda\}.
\]
The elements \(\epsilon_i=([P_i-I_0],e)\) generate \(T_1\) with sum zero by the divisor of \(Y\). The label formula expands \(([D_t],W_t)\) in these generators. CITED · Hilbert 90 writes \(h/\gamma=b/(\sigma b)\). Subtract \(\operatorname{div}b\) and a divisor at infinity (here allowed nonzero degree) whose \(\lambda\)-image is \(W_t\) from \(D_t\). The remaining invariant divisor is a pullback plus ramification coefficients modulo \(q\). CHECKED · On functions \(\sigma Y=\zeta^{-1}Y\), hence the local quotient at \(P_i\) is \(\zeta^{v_{P_i}(b)}\), giving the minus sign.

PROVED · The lattice is free of rank one on \(e\) over the cyclotomic ring \(\mathbb Z[\xi_q]\) acting by \(\xi_q=\sigma\). There \(q\) is a unit times \(\lambda^{q-1}\). Thus \(T_j\hookrightarrow T_{j+1}\) by multiplying only the second coordinate by \(\lambda\), with image the \(\lambda^j\)-kernel. Frobenius fixes \(T_1\), so its difference from identity lowers the filtration by one. CHECKED · If \(A\) lowers by \(f\ge1\), each term of \((1+A)^q-1\) lowers by at least \(f+q-1\), including \(A^q\). After \(r\) steps the difference vanishes on \(T_m\). Fixing the second coordinate then fixes the class itself by injectivity on \(\Lambda\). CITED · Surjectivity of multiplication by \(q\) on the geometric Jacobian supplies divisions. The paper descends representatives by Hilbert 90.

CHECKED · Equal labels imply the pair is zero, so \(d_t=[W']\) **and** \(W_t=\lambda W'\). Only then is \(W'=W_{t+1}\) and the next principal-divisor test justified. At the last stage this contradicts \(Ne\in\lambda^{m-1}\Lambda\setminus\lambda^m\Lambda\).

## Limits

Exact divisibility is in the lattice. Its map to the class group need not be injective. Dropping the second coordinate loses the contradiction. The proof uses split branch and infinity points. The paper's separate uniform complexity conclusion uses a CITED Hecke zero-free theorem in §11.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct gap estimate. A discrete sector label could survive coarse graining while all local classes agree, but separation says nothing about the weight of that sector or exponential decay. Trivial-center groups also rule out a universal center-only route.
