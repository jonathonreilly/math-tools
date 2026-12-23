---
name: Haar reset by planar block convolution
does: Make a coarse boundary interaction nearly constant by integrating a planar interior.
use_when: Central face weights can be merged pairwise along a dual tree.
kind: local-to-global
field: Statistical mechanics
status: proved
checked: Scan author checked the transverse quadratic obstruction
source: Hexagon 2612.05159v1 [Yan Ru Pei, Theorems 1.1 and 1.3, Lemmas 2.1–2.4, 3.2 and 3.5](https://hexagonmath.org/pdf/2612.05159v1#page=3) [2026-12-21 L252–269](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L252-L269)
found: 2026-12-21
---

## Statement

For a compact connected Lie group with bi-invariant metric, strictly positive central $C^1$ plaquette weight $w$ of Haar mean one on square two-dimensional tori, the gradient log-Sobolev constant is bounded uniformly in side at fixed $w$. A rectangular disk of area $n$ with fixed perimeter holonomy $g$ integrates to $w^{*n}(g)$ and $\|w^{*n}-1\|_\infty\le(1-\min w)^{n-1}\|w-1\|_\infty$.

## Why it works

Every internal tree merge convolves two faces. The constant part of $w$ erases all past factors. At block side $m$ let $\epsilon$ be the bound for $m^2$, $o=\log((1+\epsilon)/(1-\epsilon))$ for $\epsilon<1$. Choose $m$ with $16m(e^{8o}-1)+8m(e^{4o}-1)e^{8o}\le1/2$ for coarse entropy control. Conditional entropy and a local covariance term restore fine gradients.

## Limits

The local perturbation price contains $\exp(4m^2\operatorname{osc}\log w)$. This is a gradient estimate at fixed weight.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed in four dimensions. A link integral couples six staples already at $\beta^2|\sum s_i|^2/8$. A two-face convolution loses transverse terms. For Wilson weights the log oscillation is $2\beta$.
