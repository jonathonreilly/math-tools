---
name: Forcing a unit ratio to dominate its variable distance
does: Make a family of translated unit equations effectively finite over each fixed support without bounding the number of factors of the distance.
use_when: The distance depends on the input and ordinary fixed-distance unit estimates no longer apply directly.
kind: bound
field: Diophantine approximation
status: proved
checked: Codex by hand, the height inequality and dependence on the support
source: https://hexagonmath.org/2612.08142v1 §5 distance and ratio before the sieve lemma
found: 2026-12-26
---

## Statement

PROVED in the cubic construction, extracted criterion. Fix a number field $K$, finite set $S$ of finite places, $A=\mathcal O_{K,S}$, and a nonzero-valued computable polynomial function $f:A\to A$. Let $M(t)$ be the logarithmic norm of the numerator ideal of $f(t)$ outside $S$, divided by the field degree. Assume $M(t)\ge1+6h(t)$, $h(f(t))\le C M(t)$ with $C\ge0$ and absolute logarithmic height $h$. Take a rational prime $q$ with some place above it outside $S$, integer $b>2C+14$, and set
$$
 x=1+f(t)^b(1+qZ),\qquad y=x+f(t).
$$
All solutions $Vxy=1$ in $A^3$ with coordinates $t,Z,V$ are effectively listable, given effective field and polynomial data. The height bound for $y/x$ can be independent of $b$.

## Why it works

CHECKED. The excluded place gives $x\ne1$. Both $x,y$ are units. For $z=y/x$, divisibility outside $S$ gives $bM\le h(x-1)\le h(f)+h(z)+2\log 2$, so $h(z)>10M$. But the outside numerator of $1-z$ is exactly that of $f$. CITED the fixed-group logarithmic forms estimate on the remaining places gives $h(z)-\log2\le M+C_S\log(2+h(z))$. Absorb $M$ and bound $h(z)$, then $h(t)$. Recover $x=f(t)/(z-1)$ and hence the witnesses uniquely.

## Limits

The fixed-group constant can deteriorate as primes are added. The sparse construction also needs a separate moving-support height estimate. I did not rederive those estimates or the construction of $f$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. This would have the wrong uniformity if the support were the set of lattice scales.
