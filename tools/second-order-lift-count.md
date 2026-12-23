---
name: Counting polynomial lifts by a short vector and its derivative
does: Replace enumeration of all lifts by counting possible residue lattices through partially specified shortest vectors.
use_when: A repeated congruence in positive characteristic leaves derivative-invisible coefficients.
kind: counting
field: Arithmetic geometry
status: proved
checked: Codex checked the affine expansion, dimension bound and exponent balance by hand
source: https://hexagonmath.org/2612.05695v1 §6, p. 8, (13)–(14)
found: 2026-12-22
---

## Statement

PROVED under the paper's typicality estimates, CHECKED deterministic reduction. Let \(A=\mathbb F_q[t]\) over a fixed finite field of characteristic \(p\), \(B\to\infty,\ 1\le h=O(B)\), \(f,f_1\) homogeneous binary forms of degrees \(d,d-1\), \(d\ge2\) fixed, coefficient degrees \(O(B)\). For pairs of a monic degree-\(h\) polynomial \(x\) and projective root \(R\) of \(f\bmod x\), lift \(R\) to a basis \((R,T)\) of \(A^2\). Count pairs together with columns \(Q=\lambda R+x\mu T\) of maximum degree \(\le h\), \(\lambda\) a unit mod \(x\), satisfying \(x^2\mid f(Q)+xf_1(Q)\).

Assume uniformly at most \(q^{o(B)}\) roots per \(x\), and \(\delta=\deg\gcd(x,f(R)/x,df_R(T))=o(B)\). Form the homogeneous lattice below. Put \(\rho=2-1/p\). For a chosen shortest nonzero lattice vector \((u,v)\) of degree \(a<h/\rho\), assume for the pairs counted that \(\operatorname{Res}_Y(P,P_t+u'P_Y)\ne0\), \(P(t,Y)=f(Y,v(t))\). Then the count is at most
\[
 q^{(3p-2)h/(2p-1)+o(B)} .
\]

## Why it works

CHECKED. Divide the expansion by \(x\lambda^{d-1}\) modulo \(x\) (cancel \(x\) before reducing). The condition becomes \(\lambda f(R)/x+\mu df_R(T)\equiv-f_1(R)\). Dropping the unit constraint gives a coset of the lattice with right side zero, determinant degree \(2h-\delta\). Every lattice vector satisfies \(x^2\mid f(u,v)\). Dimension counting gives \(a\le h\). Multiples of a shortest vector contribute \(h-a+1\) dimensions. Taking its determinant against every other vector adds at most \(\max(0,a-h+\delta+1)\), since that determinant is divisible by the lattice determinant.

For \(a<h/\rho\) retain only \(v\) and coefficients of \(u\) at exponents not divisible by \(p\). They determine the resultant, divisible by \(x\) since \(x^2\mid P(t,u)\) implies divisibility of the derivative by \(x\). Its degree is \(O(B)\). CITED polynomial divisor bound gives \(q^{o(B)}\) choices of \(x\). Thus use \(q^{\rho a+o(B)}\) pairs or the crude \(q^{h+o(B)}\). Maximize \(h-a+\min(h,\rho a)\) at \(h/\rho\).

## Limits

A zero resultant defeats the saving. Without the derivative trick, if every nonzero shortest vector has \(f(u,v)\ne0\), retaining both coordinates gives exponent \(3h/2\). I did not verify the paper's exceptional-set sieve or all tabulated degree thresholds.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no use identified.
- ARGUED — the function-field analogue of the Poonen–Voloch conjecture in lower degrees. Check typical nonvanishing before refining the exponent. The derivative saving disappears in characteristic zero.
