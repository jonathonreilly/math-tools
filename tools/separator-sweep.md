---
name: Sweeping a boundary of separating normals
does: Force a lattice translate of a mesh vertex to enter a convex body by preserving degree between successive layers.
use_when: A missing lattice intersection supplies arbitrary strict labels and every small boundary simplex fits inside a translate.
kind: local-to-global
field: Toric and discrete geometry
status: proved
checked: CHECKED the projection homotopy and prism argument by hand. The paper's width-dependent mesh verifiers were not replayed.
source: https://hexagonmath.org/2612.09673v1 §§2.3 and 6.1, degree argument and boundary sweep
found: 2026-12-29
---

## Statement

PROVED in the missing-sum setting. CHECKED reusable form. Let $Y,Q$ be compact convex bodies in $\mathbb R^d$, $d\ge2$, $Q$ a polytope with a boundary triangulation. No mesh vertex belongs to $Y$. Assume for every simplex $\sigma$ and every linear form $f$ minimized on $Q$ along $\sigma$ (include zero), there is a common $z\in\bigcap_{q\in\mathrm{vert}\,\sigma}(q-Y)$ with $f(z)\le0$. Assign arbitrary $N_q(q)>h_Y(N_q)$ where $h_Y$ denotes support. Normalize the affine interpolation of the forms on each simplex. This defines a sphere map of degree one.

If also each simplex translates into $\rho Y$, $0<\rho<1$, then for every nonzero $v\in(1-\rho)(Y-Y)$ some mesh vertex $q$ and positive integer $k$ satisfy $q+kv\in Y$. Lattice $q,v$ give a lattice hit.

## Why it works

Every label on a simplex is positive on its common $z$. Thus the interpolant $N(x)$ is nonzero (use $f=0$), and it cannot be minimized at $x$ (use $f=N(x)$ on the smallest simplex containing $x$). For $u=x-\Pi_Q(x-N(x))$, nearest-point projection gives $u\ne0$ and $N(x)\cdot u\ge|u|^2$. An outward supporting normal pairs nonnegatively with $u$ and positively with the radial vector from an interior point. Straight homotopies give degree one.

CHECKED. If every positive layer misses, label all $q+kv$ with strict separators. Each prism $\sigma+[0,v]$ translates into $Y$ by convexity and the two scale bounds. Hence all its labels are positive on one vector, preserving degree under interpolation between layers. Far enough out a single form positive on $v$ works everywhere, of degree zero.

## Limits

A small diameter alone need not imply the simplex fit. The initial minimum-face condition is stronger than merely having a common vector. For the paper $Y=Z-P$ and $z=c-Z$ from the translated simplex in $P$.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No direct Wilson use. Convex feasible sets of expectations are available in principle but no lattice translation structure or boundary degree is identified.
- Oda's conjecture in higher dimension (2026-12-29) · Try to force a minimum number of retained facets. The first test is a smooth facet where the reflected simplex fails the support inequality. Open.
