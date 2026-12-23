---
name: "Two-neighbour Rayleigh test for a reversible chain"
does: "Turn a heat-bath variance inequality into a sharp exclusion interval for the transfer spectrum."
use_when: "A decimated stationary chain has a bound on the angles of adjacent conditional projections."
kind: "decay-and-gaps"
field: "Markov chains"
status: "conditional"
checked: "Scan author derived the implication also for approximate eigenvectors and checked the invariant-sector obstruction."
source: "Foss, https://github.com/wirkung-research/ym4d-all13/blob/64d401c108761c6111abc75f9bb364caf9726df8/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.pdf pp. 16–17, Theorem 4.3(1), extended here."
found: 2026-12-23
---

## Statement

Let $S$ be the positive semidefinite transition of a stationary reversible two-sided Markov chain. Suppose $(1-2q)\operatorname{Var} F\le\sum_i E\operatorname{Var}(F\mid X_j,\ j\ne i)$ for all square-integrable finite cylinders and $0<q<1/2$. Every centered spectral value satisfies $s/(1+s^2)\le q$. For $S=T^d$ with $T$ a positive semidefinite reversible transition on the same space, $-\log\|T\|_{L^2_0}\ge d^{-1}\operatorname{arcosh}(1/(2q))$.

## Why it works

Choose centered unit approximate eigenfunctions and sum over $M$ consecutive positions. At fixed $M$ the limiting correlations are $s^{|i-j|}$. Predict one summand by $s/(1+s^2)$ times the sum of its neighbours. The squared error tends to $(1-s^2)/(1+s^2)$, excluding $s=1$. The variance per site tends next to $(1+s)/(1-s)$. Divide and rearrange.

## Limits

A gap above a larger kernel cannot replace the variance hypothesis. The law assigning half its mass to each of two constant paths has all residual projections zero and a centered invariant. Control the ring limit separately.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. Test the full invariant conditional angle on a physical slab first. A positive margin below $1/2$ at fixed lattice thickness contradicts a nonzero surviving finite physical energy as the mesh vanishes.
