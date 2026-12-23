---
name: "Posterior drift at the exit of a ball"
does: "Compare joint mixtures of spherical exponential densities using a stopped Brownian observation of each natural parameter."
use_when: "Two noisy lists are easy to sample conditionally and hard to couple before the last noise."
kind: "comparison"
field: "Probability and statistical mechanics"
status: "conditional"
checked: "Scan author derived the formula by likelihood differentiation and checked the unequal-radius correction by conditioning on exit times. No kernel check."
source: "23 December scan §2, hand transfer of the entropy idea in Peroni and Weber, https://arxiv.org/pdf/2612.37339#page=23, to row 2583 §5.7."
found: 2026-12-23
---

## Statement

Let $\mu,\nu$ be any priors on a finite list $Z_e\in\mathbb R^4$ with $|Z_e|\le C$. Given the list, sample independently from densities proportional to $\exp(Z_e\cdot y)$ on the uniform unit sphere, giving laws $P,Q$. Under $\mu$ observe independent standard Brownian noises with constant drifts $Z_e$, from zero until first exit of each unit ball. At time $v$ let $H$ be block projection onto coordinates still inside, $\delta$ the difference of posterior mean vectors and $G$ the difference of posterior covariance matrices under the two priors at this same path. Then
$$D(P\Vert Q)\le\tfrac12 E_\mu\int_0^\infty |H\delta|^2dv.$$
Equality holds for deterministic common radii per coordinate. For every $T>0$ the right side is at most
$$\tfrac12 T|\delta_0|^2+\tfrac12\int_0^T(T-v)E_\mu\|HGH\|_F^2dv+C_1 n e^{-c_1T}$$
with $n$ coordinates and constants depending only on $C$.

## Why it works

Each prior is weighted by $\exp\sum_e(Z_e\cdot X_e(v)-|Z_e|^2(v\wedge\tau_e)/2)$. At exit the direction under zero drift is uniform independently of the time. Differentiating the log likelihood ratio under the first law gives half squared drift discrepancy. For its evolution the drift is $-C_\nu H\delta$ with $C_\nu$ the reference posterior covariance. This contribution to active squared error is nonpositive. Stopping only drops squared error. Survival has a geometric tail by a one-coordinate Brownian increment and the bounded likelihood.

## Limits

When deterministic radii differ the path law pays extra for exit times. The squared covariance sum includes all pairs, even across far bands. This reduction does not bound them.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open for X in the November family. First try the two bands sharing one sign versus independent signs. The marginals agree but the off-diagonal covariance at the start is nonzero. Reject any argument based only on single-band accuracy.
