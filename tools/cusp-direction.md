---
name: Removing a scaling orbit by a cuspidal cubic
does: Convert admissible primitive directions to individual ring points with a unique lift to a smooth curve.
use_when: A homogeneous norm determines a direction but arbitrary units produce unwanted copies.
kind: construction
field: Arithmetic geometry
status: proved
checked: Codex by hand, rational local test, lift and pole conditions
source: https://hexagonmath.org/2612.08148v1 §5 Recovering a direction from the cusp and §6 normalization theorem
found: 2026-12-26
---

## Statement

PROVED, rational case. Let $S$ consist of primes $47\bmod60$, $A=\mathbb Z[S^{-1}]$, and $m>0$ odd, $v_3(m)=1$, with no divisor prime in $S$. Take $k=7$. Put $y=1-2m^3Y,\ J=m^{k-1}(3Z-1)-y$. The $A$-points of
$$
 J^3=Yy^2
$$
correspond bijectively to primitive integer pairs $[a:b]$ up to common sign with $a\ne0,\ F=a^3+2b^3\in A^\times,\ 2\nmid a,\ (a,m)=1,\ b/a+m+m^k\equiv0\bmod 3m^k$. In this congruence invert $a$ modulo $3m^k$. Set $r=b/a$. The inverse is
$$
 y=a^3/F,\quad Y=b^3/(m^3F),\quad Z=(1+y(r+m)/m^k)/3 .
$$

## Why it works

CHECKED. With $x=mJ$, $y^3+2x^3=y^2$. The cusp is impossible modulo 3. Thus $r=x/y$ determines both coordinates. At an odd prime outside $S$ dividing $F$, primitivity would make $a$ a unit and $y$ nonintegral. At 2, $y$ is a unit, forcing $a$ odd. At primes dividing $m$, $y\equiv1$ locally modulo $m^3$ and $y(r+m)=m^k(3Z-1)$. Conversely the congruence gives $m\mid b$ and the displayed inverse is integral outside $S$.

PROVED and CHECKED. Adjoin $V=J^2/y=ab^2/(m^2 F)$. Then $yV=J^2,yY=JV,JY=V^2$. In variables $(y,mJ,m^2V,m^3Y)$ these are the twisted cubic minors on the chart with first plus twice last coordinate 1. The two inverse projective charts cover, giving smoothness over the field and a unique integral lift.

## Limits

For $F=p$ prime, $p\nmid abm$ ensures a pole in $Y,V$. For $Z$ also require $p\nmid b+ma$, as ensured by size in the selected family. Arbitrary directions need not have prime denominator. I did not check the full parameter sieve or all extension fields.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Dividing out arithmetic scaling does not control electric multiplicities in a trace.
