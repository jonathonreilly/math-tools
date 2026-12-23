---
name: Slit reflection for minimax recovery of an isolated atom
does: Determine how well noisy power moments resolve mass at a known isolated point.
use_when: The background has a fixed upper edge separated from the target by a small known gap.
kind: bound
field: Approximation theory
status: proved
checked: Scan author checked the transfer normalization and unresolved-atom obstruction
source: Hexagon 2612.04572v1 [Lin Tao, Theorem 1, §§2–5](https://hexagonmath.org/pdf/2612.04572v1#page=2) [2026-12-20 L330–343](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L330-L343)
found: 2026-12-20
---

## Statement

For positive measures of total mass at most one on $[0,b]\cup\{a\}$, $0<b<1$ fixed, $a=b+g<1$, $g>0$, observe moments $0,\ldots,N$ with absolute errors at most $\delta$. Let $L=\log(1/\delta)\to\infty$, $N\ge\kappa L$, $\kappa>1/\log(1/b)$ fixed, $gL^2\to u<\infty$. Minimax absolute error for the atom tends to $1/(1+\cosh(c_b\sqrt u))$, where $c_b=\lim_{g\downarrow0}\omega(b+g)/\sqrt g$ for harmonic measure of the outer circle in the unit disk slit along $[0,b]$.

## Why it works

Map to an annulus $\rho<|w|<1$ and reflect $(w^n+\rho^{2n}w^{-n})/2$ across the slit. Take $n\log(1/\rho)=L-O(\log L)$ before Taylor truncation. Duality prices coefficient noise. The zeroth moment limits each Jordan mass of a dual unit-variation witness to $(1+\delta)/2$, giving the matching lower risk after rescaling.

## Limits

Without exclusion, atoms at one and $1-\epsilon$ differ by at most $N\epsilon$ in the data and by one in endpoint mass.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Moments $a^j Z_{D+j}/(\lambda_0^jZ_D)$ give top mass $\lambda_0^D/Z_D$ for simple vacuum. Mass $\ge e^{-1/200}$ suffices, but first prove $a\lambda_1/\lambda_0\le b$ and enclose normalization errors.
