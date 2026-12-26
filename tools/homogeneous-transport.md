---
name: Transport a generating family with variable data at infinity
does: Lift a small Hamiltonian step while preserving the regular homogeneous class up to split stabilization.
use_when: The angular family at infinity varies with position and base shifts grow too fast for a direct cutoff.
kind: construction
field: Symplectic topology
status: proved
checked: CHECKED by Codex by differentiating the shift, checking the spatial transition and bounding the full vertical error. Iterated constants need no uniform infinite-step bound.
source: [Mixed coordinates and controlled transport](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/transport.tex#L120-L470) · [Smoothing under stabilization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-nearby-Lagrangian-conjecture-September-23-2026/build/sections/morse.tex#L99-L148)
found: 2026-12-22
---

## Statement

PROVED · Let $U\subset\mathbb R^d$ be bounded open. Let $F_o(x,w)$ be smooth up to the closure with uniform bounds on compact vertical sets, $0$ a regular value of $\partial_wF_o$, and $(x,w)\mapsto(x,\partial_x F_o)$ a diffeomorphism from its critical locus onto its image. For $|w|\ge R_o$ assume it equals $g(x,w)$, homogeneous of degree two, smooth off zero, with $|\nabla_w g|\ge c|w|$, $|d_xg|\le C|w|^2$, $c>0$. For a sufficiently small compactly supported Hamiltonian increment in $T^*U$, there is a family with the same properties on $U\times\mathbb R^{\dim w+2d}$ generating the transported image with diffeomorphic critical locus. Its new homogeneous part is homotopic to $g(x,w)-z\cdot p$ through $C^1$ degree-two data with nonvanishing vertical gradient off the origin.

## Why it works

Use mixed coordinates $x=X+\sigma_p(X,p)$, $P=p+\sigma_X(X,p)$ with compactly supported $\sigma$ and $I+\sigma_{pX}$ invertible. The Hamiltonian action primitive plus $(x-X)\cdot p$ supplies $\sigma$. Set
$$
\widehat F=F_o(X+\kappa z,w)+\sigma(X,p)-z\cdot p,\qquad
\kappa=\zeta(X)\beta(z)\chi(w).
$$
Take $\zeta$ compactly supported and one around the spatial support of $\sigma$, $2\delta<\operatorname{dist}(\operatorname{supp}\zeta,\partial U)$, $\|\sigma_p\|_\infty<\delta$. Let $\beta$ equal one up to $\delta$ and zero from $2\delta$. Choose $\chi$ one past $R_o$ and then falling to zero over a long logarithmic annulus, $|\nabla\chi|\le\epsilon/|w|$, $C\delta\epsilon<c/2$.

At any solution $z=\sigma_p$. The extra term in $\widehat F_w$ is $(\partial_xF_o\cdot z)\nabla_w\kappa$, costing at most $C\delta\epsilon|w|$ outside. Thus $\chi=\beta=1$ locally. Where $\zeta=1$, eliminate in the order old critical equation, $p=\partial_xF_o$, mixed equation for $X$. Outside the support of $\sigma$ eliminate $z=0$ and $p=\zeta\partial_xF_o$. The output is still $\partial_xF_o$ there. Both eliminations are regular.

For $W=(w,z,p)$ the difference from $G_0=g(x,w)-z\cdot p$ evaluated at $x=X$, and its full vertical derivative, are uniformly bounded. The shift has bounded $w,z$ support and the split term cancels. Smooth $G_0$ away from the total origin by multiplying $g$ by a cutoff in $|w|/|W|$, zero up to $\eta$ and one from $2\eta$. The errors are $O(\eta^2|W|^2)$ and $O(\eta|W|)$. Since $|\nabla G_0|$ in vertical variables is at least $\min(c,1)|W|$, take $\eta$ small then interpolate from $\widehat F$ to this smoothed model on $A\le|W|\le2A$ with $A$ large. The relative gradient error is $O(\eta+\eta^2+1/A)$. The critical set stays untouched.

## Limits

The error need not be compactly supported in all vertical variables. A short radial cutoff can lose the gradient margin. For a finite isotopy subdivision fix a common spatial support buffer first. The logarithmic radius and smoothing can change at each step.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No use seen. A stationary-set-preserving modification of the action need not preserve the integral, even in one dimension.
- Nearby Lagrangian problem (2026-12-22) · PROVED in the manuscript. A zero graph with diffeomorphic critical parametrization forces one nondegenerate point per fiber since a vertical Hessian kernel would be tangent to the critical locus and killed by its projection.
