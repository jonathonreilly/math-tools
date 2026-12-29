---
name: Two twists with a common evaluation
does: Force a single degree-zero coincidence and separate every nonzero high degree by a pair of scalar actions.
use_when: A graded stable endomorphism algebra has sparse support and two twists admit lifts to the same small target.
kind: algebraic
field: Representation theory
status: proved
checked: Codex · Checked the fiber exact sequence degree by degree and reduced scalar separation to infinite multiplicative order.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Tachikawas-second-conjecture-September-23-2026/paper.pdf §§5–7, especially §7.1. Alternative lift in https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-counterexample-to-the-Auslander-Reiten-conjecture-September-23-2026/paper.pdf §§5–8
found: 2026-12-27
---

## Statement

PROVED · Use a finite symmetric algebra $A$ in characteristic two, finite $X$, stable Hom modulo projectives and inverse syzygy $[1]$. Suppose $H^a=\underline{\mathrm{Hom}}_A(X,X[a])$ vanishes off $3m,-3m-1$ for $m\ge0$ and $H^0=k$. Let finite bimodules $U_1,U_2,Y$ be projective on either side, abbreviating tensor over $A$ by juxtaposition. Suppose $U_i X\simeq X$ stably. Under these identifications the induced operations on $H^{3m},H^{-3m-1}$ for $m\ge1$ act by $h_i^{-m},h_i^{m+2}$ respectively, with $h_i\in k^\times$ and $h_1/h_2$ of infinite order. Assume $W^a=\underline{\mathrm{Hom}}(X,YX[a])$ is one-dimensional at $-3,0$ and zero elsewhere. Require actual bimodule maps $U_i\to Y$ evaluating nontrivially at degree zero.

Normalize their evaluations to the same generator. Add a free finite bimodule surjection $Q\to Y$ and take $F=\ker(U_1\oplus U_2\oplus Q\to Y)$. Then $F$ is projective on each side. There is a unique stable $v:X\to FX$ projecting to $(1,1)$. The map $(g,j)\mapsto F(g)v+v[a]j$ from $(H^a)^2$ into $\underline{\mathrm{Hom}}(X,FX[a])$ is onto with line kernel at zero, an isomorphism for $a>0$ and $a\le-3$, and injective at $-2$.

## Why it works

CHECKED · The surjection splits separately on each side. After evaluation $QX$ disappears stably. In the long exact sequence, the target projects onto $(H^a)^2$ isomorphically away from $-3,-2,0,1$. At $-3$ both spaces vanish, at $-2$ the target is $k$ from $W^{-3}$, at zero it is the diagonal and at one surjectivity onto $W^0$ kills the boundary. Under projection the two rows are $(h_i^s,1)$ with $s=-m$ or $m+2$. Their determinant cannot vanish. This last check weakens algebraic independence to the order condition once the other data exist.

PROVED · The papers obtain the grading from a simple module over a trivial extension. A shift by two in the induction triangle produces a degree-three recurrence. Tensor two copies for two polynomial generators. The first source listed uses derived induction and a trace obstruction for the tiny target and lifts. The other takes cones of the two generators and cancels cochain defects by explicit homotopies.

## Limits

Over a finite field the determinants repeat and vanish if the positive support continues at all multiples of three. Scalar endomorphisms alone do not supply bimodule lifts. I checked the comparison conditional on the profile, not all representatives of the lifts.

## Tried on

- Tachikawa’s second conjecture (2026-12-27) — PROVED in the first source by combining this calculation with triangular conversion and transfer.
- Yang–Mills (2026-12-27) — CHECKED, uniform separation by two fixed phases fails. Divide the circle into $N$ arcs and compare $N+1$ powers of their ratio. Some positive power has distance at most $2\pi/N$ from one. The determinant test gives no cutoff-independent lower bound.
