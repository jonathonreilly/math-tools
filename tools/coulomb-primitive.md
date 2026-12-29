---
name: A logarithmic primitive for a two-center Coulomb convolution
does: Replaces a three-dimensional internal Coulomb vertex by one parameter with an inversion symmetry.
use_when: An inverse square at one center and inverse distances to two other points meet in a spatial integral.
kind: computation-to-proof
field: Post-Newtonian potential theory
status: proved
checked: CHECKED by Codex the Green identity and inversion by substituting the reciprocal parameter, not the full sixth-order calculation.
source: https://arxiv.org/pdf/2612.41164v1 Appendix S3.1, (S3.1)–(S3.3), p. 10 and (23), p. 4
found: 2026-12-26
---

## Statement

**PROVED** reduction. For a unit vector $e\in\mathbb R^3$, $Y\ne0,e$, $r=|Y|$ and $\xi=Y/r$, put
$$\Phi(Y)=\int_0^1\frac{\log(rv^2)}{|e-v^2Y|}\,dv.$$
Use the bounded one-sided values across any isolated denominator zero. Then
$$\int_{\mathbb R^3}\frac{dX}{|X|^2|X-e||X-Y|}=-4\pi\Phi(Y),
\qquad \Phi(r\xi)=r^{-1}\Phi(\xi/r).$$

## Why it works

**CHECKED.** With $H=|e-v^2Y|^{-1}$ the point source of $\Delta_Y H$ lies at $rv^2=1$, where the log vanishes. Away from the origin $\Delta\log r=1/r^2$ and $2Y\cdot\nabla_Y H=v\partial_v H$. Thus the Laplacian of the integrand is $r^{-2}\partial_v(vH)$ in distributions, giving $1/(r^2|Y-e|)$ on integration. Near zero the logarithmic singularity has vanishing flux. Equivalently perform the parameter integration against a test function, with the Newton singularity and first derivatives locally integrable.

Set $u=\sqrt r\,v$. The integrand in $\sqrt r\,\Phi$ becomes $\log(u^2)/|e-u^2\xi|$. Under $u\mapsto1/u$ its measure changes sign after reversing bounds, since $|u^2e-\xi|=|e-u^2\xi|$. The integral over the positive half-line is zero. Inversion follows and gives decay $O((1+\log r)/r)$ at infinity. The Newton potential with the same source converges off the singularities, decays by splitting at $r/2$ and $2r$, and has Laplacian $-4\pi$ times the source. The harmonic difference is zero.

## Limits

The logarithm has to vanish on the moving delta source. The equality of lengths used in inversion requires unit directions. Higher dimensions change both the Green function and the log Laplacian. The subsequent angular integration into Dirichlet beta values and the cancellation of seven-source contributions were not independently verified.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. A spatial Green integral may simplify a perturbative slab coefficient, but cancellation of finite-order potential terms also occurs in abelian calculations and supplies no uniform long-distance estimate.
