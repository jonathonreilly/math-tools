---
name: Haar integration along trees of directions
does: Bounds a four-dimensional log integral by a sum of single-face log integrals.
use_when: Face functions overlap but can be thinned into families with a free edge at every step.
kind: bound
field: Lattice gauge theory
status: proved
checked: Codex checked the open-box peeling and extended it to finite periodic boxes by random cuts.
source: https://doi.org/10.5281/zenodo.25680017 Theorem 5.3 proof of (34) and coverage/su2-lattice-2026-12-notes.md §14
found: 2027-01-01
---

## Statement

PROVED open-box mechanism. CHECKED periodic extension. In a 4D open rectangular box take $a=2$. In a periodic rectangular box with least length $L\ge3$ take $a=2/(1-1/L)$. For independent Haar links of any compact group, plaquette products $U_p$ and bounded measurable real $f_p$,
\[
 \log E\exp\sum_p f_p(U_p)
 \le a^{-1}\sum_p\log\int\exp(a f_p(g))\,dg .
\]

## Why it works

Partition orientations into two trees on the axes, with edges $01,12,23$ and $02,03,13$. Choose one uniformly and root it. For an orientation with parent $i$ and child $j$, remove all faces on a uniformly positioned $i$-layer if periodic. Independently thin the rest by $(1-1/L)/(1-1/L_i)$ for periodic lengths $L_i$. Now each face has retention probability $1/a$.

Integrate a leaf direction $j$ first. In each $i$-line of $j$ links a retained face uses two consecutive such links. The cut turns this line into a forest. Peeling from a free end integrates a face to its Haar integral, since a single link and all other factors of that face enter by translation and inversion. Delete the leaf direction and repeat. Jensen for the convex log integral at the average of these thinned exponents multiplied by $a$ gives the assertion.

## Limits

A periodic cycle cannot simply be peeled from an arbitrary end. An open-box limit can discard the surface per site. The log bound can still lose order volume, even in the limit.

## Tried on

- SU(2) Wilson action (2027-01-01), CHECKED. $f_p(g)=\beta\operatorname{Re}g$ gives pressure at most $(6/a)\log z(a\beta)$ with $z(t)=\int e^{t\operatorname{Re}g}dg$. Same for U(1). For pure SU($n$) adjoint $f_p=c|\operatorname{Tr}|^2$, phase invariance and Schur duality give moments at most $k!$, hence the thermodynamic ceiling $-3\log(1-2c)$ for $0\le c<1/2$.
