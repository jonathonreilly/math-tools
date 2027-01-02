---
name: Local degree variance from a global cubic deficit
does: Convert near saturation of a positive cubic inequality into a dimension-free mean-square bound on the one-site contractions.
use_when: A restriction or partition destroys equality of local degrees but loses little total density.
kind: concentration
field: Extremal hypergraph theory
status: proved
checked: Codex · expanded the positive reweighting and checked the remainder constants
source: https://hexagonmath.org/2612.09411v1 §2, choosing vertex weights after the maximizer lemma
found: 2026-12-29
---

## Statement

PROVED · On a finite set let $T$ be symmetric in three arguments with entries in $[0,1]$. Extend trilinearly to measures. Suppose $0\le p\le1$ and $T(\nu,\nu,\nu)\le p\,\nu(\Omega)^3$ for every nonnegative measure. For every probability $\sigma$, put $u_x=T(x,\sigma,\sigma)$, using a point mass in the first slot. Then
$$E_\sigma(u-p)^2\le\tfrac85(p-T(\sigma,\sigma,\sigma)).$$
For a recursive simple 3-graph with edge indicator $A$, one can take $p=\sup_\mu A(\mu,\mu,\mu)/(1-\sum_i\mu_i^3)$ over non-point probabilities and $T=A+p\,1_{x=y=z}$.

## Why it works

CHECKED · For $a=u-p$ test the global inequality on $(1+a/2)\sigma$. This measure stays positive and needs no normalization. With three independent draws the linear correction is $3E a^2/2$. The quadratic and cubic errors have absolute values at most $3E a^2/4$ and $E a^2/8$ because $|T-p|,|a|\le1$ and $(E|a|)^2\le E a^2$. The surviving coefficient is $5/8$. The recursive diagonal term accounts for restarting when all three samples coincide.

## Limits

The full Turán bound uses different link counts, partitions and certificates depending on the order. I did not replay those. A bound only at the reference law cannot control the perturbation. The estimate controls averages and gives no supremum over rare boundary values.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Open as a test of a three-slab decomposition. Symmetrize the cyclic product of conditional kernels and normalize into $[0,1]$. First compare its best cubic value even on point masses with the Haar average. A large diagonal advantage already makes the deficit useless. A uniform deficit and a bridge to the four-axis pressure are both missing.
- CHECKED · For a positive semidefinite entrywise nonnegative kernel $K$ on a finite set let $M=\max K(x,x)>0$. The normalized product $T(x,y,z)=K(x,y)K(y,z)K(z,x)/M^3$ has optimal cubic constant one by the two-by-two minor bound and a maximizing point mass. Even a rank-one $K=ff^*$ with nonnegative $f$ has deficit $1-(E_\sigma f^2/\max f^2)^3$. This tends to one for a localized eigenvector, despite perfect spectral purity. A proof using that normalization would need control of the ground state.
- ARGUED · For the order-twelve existence question this could stabilize a near-extremal star construction, provided one can force near equality independently. Untested.
