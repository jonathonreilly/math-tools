---
name: Endpoint certificates for repeated blocks
does: Turns two convex perspective bounds into one uniform nonlinear improvement law.
use_when: A block estimate must hold for every small positive gap with no dependence on the total number of iterations.
kind: multiscale
field: Convex optimization
status: proved
checked: CHECKED by Codex, endpoint degeneracies and recurrence by hand
source: https://arxiv.org/pdf/2612.33445v1#page=17 (§4.3, Lemmas 9–10, pp. 17–18)
found: 2026-12-22
---

## Statement

PROVED in the design problem. CHECKED scalar form. Fix $D>0$ and suppose a nonnegative next error is bounded for $0<x\le D$ by
$$x+x^2 B(x),\qquad B(x)=a+\tfrac12\sum_i\frac{(u_i+xv_i)^2}{w_i+xz_i}$$
with finitely many real coefficients and each denominator nonnegative at both endpoints. Take $0/0=0$ and a nonzero numerator over zero to be $+\infty$. If $B(0)\le-c$, $B(D)\le-c_D$ with $c,c_D>0$, the bound improves to
$$\rho(x)=x-cx^2+(c-c_D)x^3/D.$$
Starting in $(0,D]$, iteration of this upper envelope reaches zero or tends to it with $x_b\sim1/(cb)$. At zero stop. To use an envelope as the next input, the estimate must apply to every instance whose error is **at most** the input.

## Why it works

CHECKED. Weighted Cauchy–Schwarz proves convexity of each quadratic perspective along the entire segment, including a simultaneous zero by homogeneity. Use the chord, losing at most the endpoint slope in the cubic. Feasibility ensures nonnegativity and the decrease is at least $\min(c,c_D)x^2$. In the positive case $1/x_{b+1}-1/x_b\to c$. The paper also checks affine cone constraints at the endpoints after dividing out the common power of $x$, and checks polynomial identities coefficientwise.

## Limits

Endpoint checks alone fail for indefinite denominators, nonlinear feasibility constraints or an unbounded error divided by $x^2$. I did not check the numerical design search.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open. A cutoff-uniform recurrence for the Wilson pressure defect could use a finite number of blocks to get below $1/100$. Test the scaled residual for convexity first. An interior positive hump can pass both endpoint checks. No such representation has been established for Wilson data.
