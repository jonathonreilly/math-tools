---
name: Midpoint replay with a squared-distance budget
does: Turns approximate closure under midpoints into a power-law error for all finite-depth geodesic interpolants.
use_when: Defects grow like a power of chord length and paying the worst possible defect at every level loses a factor of depth.
kind: multiscale
field: Metric geometry and stability
status: proved
checked: Codex checked the dyadic replacement, feedback term and absorption by hand. The ambient depth theorem and sharp lower examples were not replayed.
source: https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/depth-stability/depth-stability.pdf §20, Proposition 8, pp. 21–22, upper estimate
found: 2026-12-28
---

## Statement

**PROVED.** In a CAT(0) space let $A\ne\varnothing$ be compact of diameter at most $D>0$. Assume for all $x,y\in A$,
$$
\operatorname{dist}([x,y]_{1/2},A)\le\varepsilon d(x,y)^q,\qquad \varepsilon\ge0,\quad0\le q\le2
$$
with $\ell^0=1$. Each root of a binary geodesic interpolation tree with leaves in $A$, arbitrary fractions and depth at most integer $m\ge1$, lies within $32\varepsilon D^q m^{1-q/2}$ of $A$.

## Why it works

**CHECKED.** Replace fraction $t\le1/2$ by the midpoint of $x$ and the interpolant at $2t$. For $t>1/2$ use the interpolant at $2t-1$ and $y$. After $n$ iterations finish with one endpoint. Each remaining term has weight halved per iteration, so expected midpoint depth is at most $M=2m$, and the root error is at most $mD2^{-n}$ by convexity.

Replay the finite midpoint tree upwards, replacing each midpoint by a nearest point of $A$. Use the **replayed** child distance $\ell_i$, node mass $\mu_i$, and correction $e_i$. The resulting root error is at most $E=\sum\mu_i e_i$. Fix $o\in A$. Corrections increase squared distance to $o$ by at most $2De_i$. The CAT(0) midpoint drop before correction is at least $\ell_i^2/4$, giving $\sum\mu_i\ell_i^2\le4D^2+8DE$.

Set $B=\varepsilon D^q M^{1-q/2}$. Since $s^{q/2}\le1+s$, we have $e_i\le(B/M)(1+M\ell_i^2/D^2)$. Summing gives $E\le5B+8BE/D$. For $16B\le D$, absorb to get $E\le10B$. Otherwise the original root is already within $D<16B$ of $o$. Let $n$ tend to infinity and use $M\le2m$.

## Limits

The expected depth bound alone cannot pay for arbitrarily many short joins at the desired exponent. One needs the energy estimate **after** the perturbations. For $q=2$ the bound is independent of depth. When $q<2$, passing to the full closed hull requires separate quantitative depth approximation.

## Tried on

- Stability of almost convex sets (2026-12-28) · **PROVED** the paper combines this with a $k^{-1/2}$ depth approximation at depth $3k$ in a curvature-controlled three-dimensional setting, giving exponent $1/(3-q)$ by balancing powers.
- Yang–Mills (2026-12-28) · **ARGUED** a local quadratic defect and a bounded CAT(0) domain would avoid losses over many scales. First test a pair of boundary data whose joined image has a linear error as the chord tends to zero. That kills the depth-independent case. No such representation of Wilson blocking is established.
