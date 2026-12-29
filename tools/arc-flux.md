---
name: Continuity of integrated critical Dirichlet flux
does: Get a compact family of continuous primitives from upper form domination on a circle.
use_when: The boundary operator has order one and arc indicators have infinite trace energy.
kind: bound
field: Discrete conformal geometry
status: proved
checked: CHECKED by Codex for near and far crossing estimates and the limiting modulus
source: https://arxiv.org/pdf/2612.40666 Lemma 5.3, p. 24, applied in Proposition 5.4
found: 2026-12-26
---

## Statement

PROVED. Let $E$ be a closed densely defined symmetric nonnegative Markov form on $L^2(S^1,d\theta)$ containing $H^{1/2}$ in its domain, with $E(f)\le C\int_{\mathbb D}|\nabla Hf|^2$ there ($H$ denotes harmonic extension). For real $h\in H^{1/2}\cap C^{0,\gamma}$, $0<\gamma\le1$, the mean-zero distribution $V$ with $\langle V',g\rangle=E(h,g)$ has a continuous representative. Its oscillation is $\lesssim_\gamma C[h]_\gamma$ and increments over sufficiently small angular distances $\ell$ are
$$\lesssim_\gamma C[h]_\gamma\big(\ell^{\gamma/2}+1/\log(e/\ell)\big).$$
Uniform bounds at fixed exponent give precompactness in the uniform norm.

## Why it works

CITED resolvent facts. For the associated operator $A$, replace it by $A(I+tA)^{-1}$. Constants cost zero, so the symmetric Markov resolvent represents the bounded form by half of a double difference integral against a positive symmetric measure. An arc increment is now the integral of $h(x)-h(y)$ over oriented crossing pairs.

CHECKED. At distance $\rho/2<d\le\rho\le\sqrt\ell$ such pairs cross an endpoint. A smoothly truncated ramp of slope $1/\rho$ there has trace energy bounded by a constant via $\|g\|_2\|g'\|_2$, and separates the pair by at least $1/2$. Each shell therefore costs $O(C)$ in mass. Sum the Hölder gains. For farther pairs a log cutoff centered at the arc midpoint with radii $\ell,\sqrt\ell/4$ separates them at energy at most $2\pi/\log(1/(4\sqrt\ell))$. Subdivide to bound global oscillation. Compactness and distributional convergence identify the unique limit.

## Limits

ARGUED. Sign of the jump measure matters. An order bound alone does not license testing an arc indicator. I did not check the triangulation compactness theorems.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use seen. A compact boundary primitive alone cannot shrink the torus defect.
