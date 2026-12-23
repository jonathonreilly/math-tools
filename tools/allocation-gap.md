---
name: Reverse entropy of a martingale allocation
does: Turn a dual objective gap into an exact divergence on the full conditional law.
use_when: A regularized coupling optimizes a linear payoff with a conditional barycenter constraint.
kind: comparison
field: Optimal transport
status: proved
checked: none
source: Hexagon 2612.03692v1 [Ercan, Theorem 6.8, (6.15)–(6.19)](https://hexagonmath.org/pdf/2612.03692v1#page=16) [2026-12-18 L77](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L77)
found: 2026-12-18
---

## Statement

Let $\lambda$ be the law of $(X,\Xi)$ in $\mathbb R^d\times\mathbb R^d$ with $E|\Xi|<\infty$ and $X\sim\mu$ below a finite atomic probability $\nu$ in convex order. Fix $\varepsilon>0$. Over couplings $\Gamma$ of $\lambda$ with $Y\sim\nu$ write $J(\Gamma)=E_\Gamma[\Xi\cdot Y]-\varepsilon D_{\rm KL}(\Gamma\Vert\lambda\otimes\nu)$. Let $p$ be its maximum subject to $E[Y\mid X]=X$, attained uniquely at $\Gamma_*$. For $Z\in L^2(\mu;\mathbb R^d)$ maximize $J(\Gamma)+E_\Gamma[Z(X)\cdot(Y-X)]$ over all couplings of those marginals, obtaining $V(Z)$ and unique optimizer $\Gamma_Z$. Then $p=\inf_Z V(Z)$ and $V(Z)-p=\varepsilon D_{\rm KL}(\Gamma_*\Vert\Gamma_Z)\ge2\varepsilon\|\Gamma_*-\Gamma_Z\|_{\rm TV}^2$, with TV half the $L^1$ distance.

## Why it works

Separate the convex hypograph of attainable rewards and conditional means at the required mean. In the Gibbs log density the two marginal potentials cancel on taking differences. The multiplier term vanishes at the martingale allocation. Disintegration leaves the average divergence conditional on both source variables.

## Limits

The infimum need not be attained. Discarding $\Xi$ can strictly decrease the divergence. Bounding the gap still requires a lower bound on $p$ or information on the optimizer.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. For a blocked Wilson marginal the optimal allocation is unknown. Check that the target is finite and the barycenter constraint feasible before treating this as a computable error.
