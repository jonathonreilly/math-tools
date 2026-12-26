---
name: Correcting a cubic jet on a principal neighbourhood
does: Change a parameter without changing the prescribed cubic jet or the unit on a second closed set.
use_when: Two restrictions meet in mixed characteristic and the parameter can move within a congruence class.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex by hand, the mixed term and common denominator. Lean checked the identity modulo the fourth power and a failed weakening
source: https://hexagonmath.org/2612.08133v1 §2 matching restrictions and the three resultant examples
found: 2026-12-26
---

## Statement

PROVED in the paper for $6\mid L$. CHECKED in this local form. In a commutative ring $B$ take $J,L,c,c',u,U'\in B$, an integer $b\ge4$, an ideal $I$ and a coefficient $R\in B$ with $2R=L^2$. Require $u$ invertible modulo $J$ and $U'$ invertible modulo $I$. Suppose
$$
 U'\equiv u(1+JL+J^2 R)\pmod{J^3},\qquad
 \delta=(c'-c)u^2J^2R\in I+(J^b).
$$
There exist $U\equiv U'\pmod I,\ U\equiv U'+\delta\pmod{J^b}$ and $\rho\in1+IJ^b$ with $U$ a unit in $B[1/\rho]$. For $t=U-u$ there,
$$
 t^2(1+ct)/U\equiv uJ^2L^2+c'u^2J^3L^3\pmod{J^4}.
$$
The choice $R=L^2/2$ works whenever 2 is invertible. With $L=6a$ use $R=18a^2$ in any characteristic.

## Why it works

CHECKED. Add the $I$-part of $\delta$ to $U'$. Any maximal ideal over $IJ^b$ contains one of the two factors, so $U$ is invertible modulo the product. Choose $\rho=UD\equiv1$ there. To avoid dividing by $u$, multiply the desired congruence by $U$. Write $t=JuL+J^2R(u+(c'-c)u^2)\bmod J^3$. The degree-three coefficient of $t^2(1+ct)$ equals $2uLR(u+(c'-c)u^2)+cu^3L^3=u^2L^3+c'u^3L^3$, as on the multiplied right side.

## Limits

CHECKED. Integrality of $J^2L^2/2$ alone would not suffice. In $\mathbb Z_{(2)}$ take $J=2,L=u=1,\ c=c'=0,\ U'=U=5,\ I=(2)$. The putative expansion with the half taken after multiplication holds, yet $16/5\not\equiv4\bmod16$. For a proper product ideal the construction keeps a nonempty closed set. One denominator may depend on that set. This gives no global point. CITED the source ring and input encoding, whose global obstruction I did not rebuild. For a domain, several such localizations over the same closed set combine by multiplying denominators.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Adjusting finite jets with a different denominator at each test gives no uniform real bound.
