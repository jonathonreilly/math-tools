---
name: A tangent lift with one localized coordinate
does: Realize a congruence-selected elliptic abscissa on a smooth quartic while keeping two coordinates integral.
use_when: A singular denominator-clearing model must retain congruences and use only a prescribed set of inverted primes.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex on the tangent expansion, smooth exceptional fiber and integrality of the power-of-three lift.
source: https://hexagonmath.org/pdf/2612.08154v1 pp. 38–41, (10)–(12), §§12.1–12.2, two-parameter case
found: 2026-12-26
---

## Statement

PROVED for the following lift. Write
\[
 F(u,y)=y^2+uy+y-u^3-u^2-9u-13,\quad
 x=1+BX,\quad z=21(r+BU),\quad A=xz,
\]
where \(r>0\) is an integer and \(B=3^h,\ h\ge1\). The surface
\[
 G=(xw)^2+(10+3xz)w-2z^2-xz^3=0
\]
is smooth and geometrically integral in characteristic zero. It maps to \(F=0\) by \(u=1+A,\ y=4+A+x^2w\).

Take a rational point of \(F=0\) with \(u-1=M/N^2\) reduced, \(N>0\), \(21\mid M,\ \gcd(N,21)=1,\ M/(21N^2)\equiv r\bmod B\). Then it has infinitely many lifts with \(X\in\mathbb Z[1/(2N)],\ U,w\in\mathbb Z\). Conversely such a lift implies \(A/21\equiv r\bmod B\) in that localization.

## Why it works

CHECKED. The tangent at \((1,4)\) has slope one. Expansion gives \(F(1+A,4+A+x^2w)=x^2G\). Away from \(x=0\), solve \(z=(u-1)/x,\ w=(y-4-A)/x^2\), obtaining a product with the multiplicative group. At \(x=0\) the equation is \(10w=2z^2\) with nonzero derivative in \(w\) and no entire extra component.

Put \(C=N^3(y-4-A)\in\mathbb Z\), since negative abscissa valuation on the integral Weierstrass equation forces twice the ordinate valuation to be three times the abscissa valuation. Choose \(q=2^j\) with \(N^2q\equiv1\bmod B\). Such powers recur since \(v_3(4^{3^a}-1)=a+1\) by cubing. Take
\[
 x=1/(N^2q),\quad z=Mq,\quad w=CNq^2 .
\]
The two congruences give \(X=(x-1)/B\) in the stated localization and \(U=(z/21-r)/B\) integral. Both projected coordinates are unchanged. Conversely expand \(A/21=(1+BX)(r+BU)\).

## Limits

This lift uses the power-of-three format. The paper's scalar format needs extra conditions at primes dividing the scalar. Distinct lifts do not imply distinct abscissae. I did not audit the modular-symbol calculation, the CITED use of Kato's theorem, or the recursive selection of allowed denominators in the tower.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use for this arithmetic change of variables.
- Hilbert's tenth problem over large subrings of the rationals (2026-12-26). ARGUED. An explicit coordinate-saving device when selected abscissae have controlled denominators. Test whether two and every denominator prime are invertible without admitting unwanted indices.
