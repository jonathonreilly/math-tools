---
name: Pentagon constant terms as differentiated Weyl sums
does: Convert a signed lattice derivative of reciprocal gamma products to a positive finite binomial sum with a support test.
use_when: Five cyclic exchange variables arise together with a removable Weyl denominator.
kind: algebraic
field: Mirror symmetry and special functions
status: proved
checked: CHECKED by Codex by independent coefficient extraction, support inequalities and two parity cases
source: https://hexagonmath.org/2612.08290v1 §7, Weyl sum, including the proposition for general exponents
found: 2026-12-26
---

## Statement

PROVED. For nonnegative integral \(e_0,\ldots,e_4\), put
\[
 u=(x,y,(1+y)/x,(1+x+y)/(xy),(1+x)/y),\quad
 t=(e_2,e_4,e_1,e_3,e_0),\quad 2b_i=t_i-t_{i+1}+t_{i+2}-t_{i+3}+t_{i+4}
\]
cyclically modulo five. Let \(\eta=0\) for even \(\sum e_i\) and \(1/2\) otherwise. Write \(F(z)=\prod_i[\Gamma(1+b_i+z)\Gamma(1+b_i-z)]^{-1}\). Then
\[
 [x^0y^0]\prod_i u_i^{e_i}
 =(-1)^{2\eta}\Big(\prod_i e_i!\Big)\sum_{m\in\mathbb Z+\eta}(zF(z))'|_{z=m}.
\]
It is positive exactly when every distinct pair of \(b_i\)'s has nonnegative sum. To evaluate, put \(R=e_2+e_3-e_0,\ S=e_3+e_4-e_1\). Sum
\(\binom{e_3}{k}\binom{e_2}{S-k}\binom{e_4+e_3-k}{R}\)
over \(0\le k\le e_3\), taking impossible choices as zero.

## Why it works

The derivative must retain terms with a single reciprocal-gamma zero. Write \((B,p,q,r,s)=(b_3,b_1,b_2,b_4,b_0)\). In the sum from \(-B\) to \(r\) evaluate \(zF(z)\) at \(z=m+\epsilon\), replacing \(B,r\) simultaneously by \(B-\epsilon,r+\epsilon\). Outside that interval a factor remains identically zero. On a symmetric extension the parameter derivatives cancel by oddness. The shift makes a terminating very-well-poised \({}_6F_5(-1)\) with termination parameter \(-B-r\). CITED Whipple transformation reduces it to a \({}_3F_2(1)\). Reflection gives a prefactor \(\sin(2\pi(-B+\epsilon))/(2\pi)\), whose derivative supplies the parity sign. This route applies when all pair sums are nonnegative. A negative pair forces at least two zeros at every lattice point.

## Limits

CHECKED. Taking \(y^k\) from the middle trinomial gives the binomial formula directly. With \(j=e_3-k\) its support is \(\max(0,B-p,B-q)\le j\le\min(B+r,B+s)\) provided \(p+B\ge0\). Together with the five given edge sums these inequalities test every pair. For \(e=0\) only the derivative at zero survives. For \(e=(1,0,0,0,0)\) the alternating inverse has a negative pair and both sides vanish. I did not audit the geometric quasimap comparison or reprove Whipple’s formula.

## Tried on

- Mirror symmetry for orbifold del Pezzo surfaces (2026-12-26) — Use the pair test to compare supports before deriving the full period. Six cyclic labels destroy uniqueness of this alternating inverse.
- Yang–Mills — No five-variable exchange identity for the Wilson integral identified.
