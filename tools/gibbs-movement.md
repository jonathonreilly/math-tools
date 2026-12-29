---
name: Gibbs entropy decrease via a minimizing movement
does: Bounds the sum of entropy losses in separate conditional redraws by the benefit of one joint Wasserstein step.
use_when: One-coordinate potentials may be rough or nonconvex but their mixed interaction cost and a global logarithmic Sobolev constant are controlled.
kind: comparison
field: Optimal transport and Markov chains
status: proved
checked: Read the determinant comparison and checked the four-dimensional interaction count and entropy linearization by hand. Optimal transport regularity cited.
source: https://doi.org/10.5281/zenodo.25683381, Theorem 2, Corollary 3, Remarks 4 and 7 and Example 16
found: 2026-12-27
---

## Statement

PROVED in the source, stated here for a finite product of connected compact Riemannian manifolds without boundary. Put $\mu\propto e^{-V}dx$ for product volume, $V\in C^2$, $d^2$ the sum of squared component distances, $F(\nu)=\mathrm{KL}(\nu|\mu)$. Assume $\kappa\ge0$ and
$$
 V(y)-V(x)-\sum_i[V(x^{i\to y})-V(x)]\ge-\kappa d(x,y)^2/2
$$
where only coordinate $i$ is replaced. For any $\nu,\nu'$ with finite relative entropy, the decreases $D_i$ in $F$ from redrawing each coordinate separately from its conditional equilibrium law starting at $\nu$ satisfy
$$
 \sum_i D_i\ge F(\nu)-F(\nu')-\kappa W_2^2(\nu,\nu')/2 .
$$
If $F(\nu)\le 2\int |\nabla\sqrt{d\nu/d\mu}|^2 d\mu/\rho$ for all laws with Sobolev square root and $\rho>0$, the sum is at least $\rho F(\nu)/(\rho+\kappa)$.

## Why it works

A partial optimal transport leaving the other coordinates alone cannot reduce entropy more than the conditional redraw. Its Jacobian uses a principal block. Fischer's inequality bounds the product of the block determinants below by the joint determinant. On product manifolds the extra exponential Jacobians appear once on both sides. The potential comparison is exactly the assumed finite difference. For $e_s=\min_{\nu'}[F(\nu')+W_2^2(\nu,\nu')/(2s)]$ the first variation gives Fisher information $-2e'_s$ a.e. Thus $(1+\rho s)e_s$ is nonincreasing. Use $s=1/\kappa$ or a limit.

## Limits

A global logarithmic Sobolev inequality is required for the stated entropy fraction. An infinitesimal mixed Hessian lower bound alone need not give the required finite difference. Overlapping blocks require a different weighted condition.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. Unit quaternion metric and plaquette couplings in $[0,\beta]$ give $\kappa=18\beta$ in dimension four. Eight parallel classes on even tori give centered operator gap at least $\rho/[8(\rho+18\beta)]$ by linearizing the sum. Open. A slow collective trial with small diffusion Rayleigh quotient can kill the required global constant even with good local laws.

