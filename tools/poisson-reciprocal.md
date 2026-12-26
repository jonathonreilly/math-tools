---
name: Realizing reciprocal defect moments by Poisson checks
does: Turn all normalized reliability defects into reciprocal observation rates in a single experiment.
use_when: The proposed dual variables must simultaneously be moments of one physical message law.
kind: construction
field: Information theory
status: proved
checked: CHECKED the generating functions, integrability of the weighted intensity and the first-arrival bound by hand. No audit of the Fourier variational optimizer or achievability.
source: https://arxiv.org/pdf/2612.39978 §6, pp. 21–24, especially (10)–(13)
found: 2026-12-26
---

## Statement

PROVED. Use binary-input symmetric experiments with a uniform bit. Write $U=|\mathbb E[X\mid Y]|$ for a sign bit $X$. A reliability $r$ can be implemented by revealing $r$ and reporting a sign with crossover probability $(1-r)/2$. For $a>0$ and any probability law of $U\in[0,1]$ with $\Pr(U<1)>0$, put
$$D_j=a(1-\mathbb E U^{2j}),\qquad j\ge1.$$
There is a family of experiments $W_u$, $u\ge0$, with $\mathbb E U(W_u)^{2j}=e^{-uD_j}$. Thus sending these marks at intensity $t\,du$ yields per-unit-time rates $B_j=\int_0^\infty \mathbb E U(W_u)^{2j}du=1/D_j$ simultaneously. The same conclusion holds for positive coordinatewise limits of these $D$ with finite $D_1$.

Use independent Poisson points and independent reports conditional on the **same** bit. For $t>0$, the pooled message $Y(t)$ has moment at least $t/(t+D_j)$ in coordinate $j$. Independent pooling of $i$ such experiments gives time $it$.

## Why it works

CHECKED. At mark $u$, take a product of $N\sim{\rm Pois}(au)$ independent reliabilities, empty product one. Its moment is the probability generating function evaluated at $\mathbb E U^{2j}$. For a limit, compactness and polynomial density on $[0,1]$ give a unique limiting law of the square at each $u$ and weak continuity in $u$. Integrate the exponential. Total mark intensity is infinite but the integral of squared reliability is $1/D_1$. Construct the observation by increasing bounded windows, using convergence of the bounded posterior martingale. The first point has density $te^{-tu}$, and ignoring all later data can only decrease the convex posterior moment by Jensen. Integrating gives the bound. Superposition gives the time scaling.

## Limits

The product is a check operation, distinct from pooling observations of one bit. Reciprocating an arbitrary positive sequence need not produce moment rates. A perfect input alone gives zero defects. The paper uses these experiments as tests, without requiring a decoder to visit them.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use seen. The multiplication step requires independently generated marks. Replacing neighboring Wilson plaquettes by such marks drops their shared links and constraints.
