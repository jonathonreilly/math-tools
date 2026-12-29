---
name: Upgrading almost-everywhere comparison by horizontal zero intervals
does: Turn one-direction logarithmic energy and geometry of contact into strict comparison.
use_when: A single exceptional fiber could defeat a maximum principle and holes project to transverse intervals.
kind: rigidity
field: Nonlinear potential theory on fractals
status: proved
checked: CHECKED by Codex on a rectangle including the exceptional-fiber step
source: https://arxiv.org/pdf/2612.40563 §6, Lemmas 6.5–6.8 and Proposition 6.7, pp. 39–43
found: 2026-12-26
---

## Statement

PROVED in the carpet charts. CHECKED in the following abstract form. On a bounded open rectangle $I\times J$ let $W\ge0$ be continuous and bounded with
$$\sup_{n\ge1}\|\partial_t\log(1+nW)\|_{L^2(I\times J)}\le M<\infty$$
in the weak sense. Suppose (i) if there is any zero, the projection of the zero set to $I$ has positive measure, and (ii) for every identically zero column $s$, some $t$ and an open interval $U\ni s$ satisfy $W(U,t)=0$. Then $W>0$ everywhere or $W\equiv0$.

## Why it works

CHECKED. Slice simultaneously for countably many $n$. The integral over $s$ of the squared vertical oscillation of the logarithm is at most $|J|M^2$ by absolute continuity and Cauchy–Schwarz. Fatou excludes a positive-measure set of mixed columns. Hence (i) gives a zero column. All zero columns form a relatively closed set. By (ii), almost every column over $U$ is zero, hence all are by continuity. Connectedness finishes.

PROVED in the source. The coordinates are a harmonic function and its flux conjugate. Hole interiors have constant conjugate and varying harmonic coordinate. Each vertical fiber meets their images. A zero outside holes either reaches one or propagates along a continuum with nonzero horizontal oscillation (CITED comparison input in §6.3).

## Limits

CHECKED. $W(s,t)=|s|$ on $(-1,1)^2$ has zero derivative in the tested direction and only an exceptional zero column. Both geometric steps deserve proof in new charts. I did not rebuild the carpet energy or degree theory.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Zero sets of trace differences need not propagate along continua. A related target is strong comparison for degenerate p-harmonic equations in higher dimensions, where finding transverse contact sets would be the test.
