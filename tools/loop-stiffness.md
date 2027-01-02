---
name: Conditional stiffness of a Wilson loop
does: Bounds a conditional loop Laplace transform by minimizing a quadratic form in link speeds.
use_when: An exterior is arbitrary and a lower bound on local fluctuations is needed.
kind: concentration
field: Lattice gauge theory
status: proved
checked: Codex checked Haar invariance, corner costs, the score estimate and constants in four dimensions.
source: https://doi.org/10.5281/zenodo.25552327 §2 Theorem 2 and §2.3, related https://doi.org/10.5281/zenodo.25552222 §2
found: 2027-01-01
---

## Statement

PROVED. On $\mathbb Z^d$, $d\ge2$, or a torus with sides at least five and more than two beyond the dimensions of the loop, condition SU(2) Wilson theory at $\beta>0$ on all edges off a fixed loop of distinct links. Start on a straight part. Any face meeting it more than once must meet exactly two consecutive links at a corner. Write $C$ for the product of the $n$ oriented quaternions and $K$ for the corner indices. Let
\[
 \kappa=\min_{\sum v_i=1} \left[2(d-1)\sum v_i^2+2\sum_{i\in K}v_i v_{i+1}\right].
\]
For every exterior and $u\ge0$,
\[
 |EC|^2\le \frac{\beta\kappa}{\beta\kappa+3},\quad
 E(1-\operatorname{Re}C)\ge\frac{3}{2(\beta\kappa+3)},\quad
 E e^{-u(1-\operatorname{Re}C)}\le(1+u/(\beta\kappa+3))^{-3/2}.
\]
For a rectangle with both sides at least two, $1/\kappa=(n-8)/(2d-2)+8/(2d-1)$. For one plaquette use the same conclusions separately with $\kappa=(2d+1)/4$.

## Why it works

CHECKED. Rotate each prefix $P_i$ on the left by $\exp(ta\sum_{j\le i}v_j)$ for a unit imaginary quaternion $a$. Prefix coordinates preserve product Haar. Each corner pair rotates jointly at speed $v_i+v_{i+1}$ and a single link at speed $v_i$. Hence after tilting by $u\operatorname{Re}C$, the negative second log derivative is at most $J=\beta\kappa+u$. For one face the full product costs one and all other faces cost $(2d-3)\sum v_i^2$.

Integration by parts bounds the score variance by $J$. Write $h=EC/|EC|$ in the tilted law when defined. For each of three orthogonal $a$, differentiating $\langle C,ah\rangle$ and applying Cauchy–Schwarz yields $|EC|^2\le J E\langle C,ah\rangle^2$. Sum to get $3|EC|^2\le J(1-|EC|^2)$. Use $1-\sqrt{1-x}\ge x/2$ and integrate the tilted deficit.

## Limits

Shared links between test loops or a face touching two different loops can spoil conditional multiplication. Full-period wraps require checking the incidences again. This is a lower fluctuation bound. The circle analogue uses one tangent direction.

## Tried on

- Wilson slab (2027-01-01), CHECKED. Average over the other links to get a deficit of at least $2/(3\beta+4)$ per fully live 4D face even under arbitrary wall values. The bound leaves a nonvanishing interval for the two phase means at fixed coupling.
