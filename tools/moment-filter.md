---
name: Endpoint-normalized moment filter
does: Optimize a polynomial that preserves an endpoint while suppressing a measured spectral distribution.
use_when: The available estimate is on a specific test vector and the transfer spectrum itself is inaccessible.
kind: bound
field: Spectral theory
status: proved
checked: Scan author checked interpolation obstruction and interval cost
source: [Abdul-Hadi, paired observations](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/rotating-bridges.tex#L1003-L1057) [2026-12-19 L109–128](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L109-L128) [2026-12-19 L449–455](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L449-L455)
found: 2026-12-19
---

## Statement

For $0\le K\le I$ self-adjoint and $s_j=\langle u,K^ju\rangle$ through $2m+1$, minimize $v^\top[s_{i+j}-s_{i+j+1}]_{0\le i,j\le m}v$ over $\sum v_i=1$. This equals $\min_{p(1)=1,\deg p\le m}\int(1-x)p(x)^2d\mu_u$. For $m+1$ distinct atoms $x_i<1$ of mass at least $w_i>0$ the minimum is at least $(\sum_i L_i(1)^2/[w_i(1-x_i)])^{-1}$ with $L_i(x)=\prod_{j\ne i}(x-x_j)/(x_i-x_j)$. With $|s_j-\hat s_j|\le\delta_j$ any admissible $p$ gives upper bound $\sum(a_j\hat s_j+|a_j|\delta_j)$, $a_j=[x^j]\,(1-x)p^2$.

## Why it works

Interpolate the value one and apply weighted Cauchy–Schwarz. Combine coefficients before charging errors. For roots $0\le t_i<1$ the common-error charge is exactly $2\delta\prod_i((1+t_i)/(1-t_i))^2$ by evaluating the alternating polynomial at $-1$.

## Limits

Up to $m$ subunit atoms alone can be annihilated. Near-one roots can destroy precision. Enclosures must be simultaneous.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. For $B=(\Theta F)\tau_{kd}F$ use the spatial sum of translates of $(1-\tau_{4w})^2 B$ divided by $P^{3/2}$ with $w=(k+2b)d$ and $bd$ enclosing the mark with margins. Condition on slices, apply the even projection to each real component and take common limiting moments of the even–odd–even contraction at $m=\lfloor(k-4)/2\rfloor$. Under the [pressure hypothesis](three-slab-excess.md), a polynomial times $e^{-2\kappa k}$ upper bound on both minima suffices for support in $[0,e^{-\kappa}]\cup\{1\}$. Use the same rate across families. An atom lower bound above target kills the filter.
