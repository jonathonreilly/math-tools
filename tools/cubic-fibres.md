---
name: A cubic resolvent for a Keller map
does: Parametrize the generic fibre of a constant-Jacobian map by admissible roots of a cubic.
use_when: A local inverse test misses collisions and elimination introduces a denominator.
kind: counterexample
field: Polynomial maps
status: proved
checked: Codex checked the determinant, cubic identity and three preimages in Lean 4.37.1 and derived the generic Jacobian by hand.
source: https://zenodo.org/records/21461572 §§1–2, pp. 1–2, Giannini v1.1, after https://x.com/__alpoge__/status/2079028340955197566
found: 2026-12-22
---

## Statement

**PROVED** Over $\mathbb C$, put $u=1+xy$, $w=u^2z+y^2(1+3u)$ and
$$ (a,b,c)=F(x,y,z)=(uw,\ y+3xw,\ 2x-3x^2y-x^3z). $$
Then $\det DF=-2$ everywhere. For $a\ne0$ its fibre is in bijection with the **distinct** roots $Y$ of
$$ (b-Y)^2(b+2Y)-18a(b-Y)+27a^2c=0 $$
for which $Q=Y^2-bY+3a\ne0$. Recover $y=Y$, $x=(b-Y)/Q$, $u=3a/Q$, $z=(a/u-Y^2(1+3u))/u^2$. In particular $(0,0,-1/4)$ and $(\pm1,\mp3/2,13/2)$ all go to $(-1/4,0,0)$.

## Why it works

**CHECKED** Use $b-y=3xw$ to obtain $Q=3w$. The recovery formulas give the first two coordinates identically. Substitution gives the cubic, linear in $c$ with nonzero coefficient, hence the last coordinate too. Independently, change coordinates to $(a,b,y)$. Since $b=y+3xa/u$ and $a_z=u^3$, the first determinant is $3au$. Differentiate the cubic holding $a,b$ fixed to get $c_y=-6Q/(27a^2)$. Their product is $-2$ on a dense open set, hence everywhere.

[Lean](../work/anthropic/b01/Jacobian.lean) checks the polynomial determinant of the displayed map's hand-differentiated rows, the substituted cubic and rational collisions. Log. The differentiation and inverse argument above are by hand.

## Limits

Reject $Q=0$ even if the resolvent vanishes. The chart does not count fibres over $a=0$. No check of the later iteration or monodromy claims.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct gap use. It warns against turning local gauge coordinates into an injective parametrization without counting sheets.
- Plane Jacobian conjecture (2026-12-22) — ARGUED, open as a transfer. Seek an elimination with a linear last target and a compensating determinant. Failure to cancel its poles kills a proposed map.
