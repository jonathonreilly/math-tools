---
name: A coefficientwise Hoffman bound for independent sets
does: Bounds every coefficient of an independence polynomial using one spectral endpoint.
use_when: An additive error in the Hoffman fraction would overwhelm a sparse count.
kind: counting
field: Spectral graph theory
status: proved
checked: CHECKED the full induction including rounding by hand.
source: https://hexagonmath.org/2612.05744v1 §3, finite proposition
found: 2026-12-22
---

## Statement

PROVED. For a finite simple $d$-regular graph on $M$ vertices with $d\ge1$ and least eigenvalue $-\mu$, set $\beta=(d+\mu)/M$, $q=1-\beta$, $h=\lceil\mu/\beta\rceil-1$. The number of independent $m$-sets for each $m\ge0$ is at most
$$\sum_{j=0}^m\binom h{m-j}\binom{M-h}j q^{j(j-1)/2},\qquad 0^0=1.$$

## Why it works

CHECKED. The complement eigenvalue $\mu-1$ implies $0\le q<1$. For each induced set $S$ bound its polynomial coefficientwise by $(1+x)^h F_{(|S|-h)_+}(x)$ where $F_l=\sum_j\binom lj q^{\binom j2}x^j$. This holds for $|S|\le h$. Otherwise write $|S|=h+l$. The centered indicator gives average degree at least $\beta|S|-\mu$. Include or exclude a maximum-degree vertex. Inclusion leaves at most $h+\lfloor q(l-1)\rfloor$ vertices since $\beta h\ge\mu-\beta$. Now
$$F_{\lfloor q(l-1)\rfloor}(x)\preceq F_{l-1}(qx),\qquad F_l(x)=F_{l-1}(x)+xF_{l-1}(qx).$$
The first inequality follows factor by factor on falling factorials when the left coefficient is nonzero. The two branches close exactly.

## Limits

ARGUED. The bound may exceed the trivial count. The graph must supply the induced-degree lower bound at every size. I did not check the asymptotic transition claims.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. For a polymer incompatibility graph check regularity and whether the desired series is nonnegative. Absolute values that lose physical cancellations make this a poor weak-coupling test.
- Off-diagonal Ramsey numbers (2026-12-22). ARGUED, open. Test the split sum on a regular forbidden-clique host before random restriction.
