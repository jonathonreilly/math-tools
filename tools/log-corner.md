---
name: Resolving coalescing curvature zeros with a logarithmic variable
does: Turn a singular logarithmic curvature expansion into a quadratic threshold with derivative control.
use_when: A small coefficient times a diverging logarithm competes with two algebraic errors.
kind: multiscale
field: Asymptotic analysis of Bose gases
status: proved
checked: Codex checked the rescaling, the remainder and the double root by hand.
source: Hexagon 2612.05899v1 [§§4–5, Prop. 4.3, Lemmas 5.1 and 5.3, Thm. 5.4](https://hexagonmath.org/pdf/2612.05899v1#page=10)
found: 2026-12-22
---

## Statement

PROVED in the paper's model. CHECKED as the following reusable implication. Take $A\to\infty$, $b$ in a fixed compact subset of $(0,\infty)$, $w>0$, $\delta\ge0$. Put
$$y=\delta w^2,\quad v=e^y/w^4,\quad s=1/(Aw),\quad \lambda=s\log(bv/(1-v)).$$
Suppose $135K=-14y-8v-2\lambda-7s+R(y,v,s,\lambda)$ near zero, where $R$ is analytic there, vanishing through degree one (fixed, or uniformly bounded on a common complex neighborhood). Set $X=w^3\log A/A$, $\ell=\delta A^2/\log^2 A$, $t=X/\log A$, $\rho=(\log A/A)^{4/3}$. On compact positive $X$ intervals and bounded $\ell\ge0$,
$$135w^4 K/8=-1+t\big(\log(At)/3-(2\log b+7)/8\big)-7\ell X^2/4+O(\rho)$$
with any fixed number of $X,\ell$ derivatives. There is a locally unique double zero in $X$ near $(X,\ell)=(6,1/63)$ for large $A$, separating two local roots below the critical $\ell$ from none above.

## Why it works

Treat $\lambda$ as an independent variable before differentiating. All four inputs and their fixed-order derivatives on these sets are $O(\rho)$, while $w^4=O(1/\rho)$. Use $\log(bv/(1-v))=\log b-4\log w+O(\rho)$. CHECKED. The limit $-1+X/3-7\ell X^2/4$ has zero value and slope there, negative second derivative and nonzero $\ell$ derivative. Thus the maximum crosses transversely. The rate of convergence to the parabola includes a $\log\log A/\log A$ term.

## Limits

This is local. To count all roots the paper separately confines escaping zeros by balancing $14y+8v\sim8s\log w$ and checking their crossing direction. The Popov equation of state is assumed. I did not verify the finite-parameter interval calculations or the model's physical accuracy.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested. If two cutoff errors compete with a logarithm along a proposed scale change, test their differentiated expansion on a compact rescaled interval. An uncontrolled order-one remainder or an escaping mode kills the argument. No such expansion of the Wilson defect is supplied.
