---
name: Recovering saddle orders along a monodromy cycle
does: Groups candidate regions by the orders of coordinates, the polynomial and its log Hessian on a critical branch.
use_when: Signed terms cancel on a face of the Newton polytope and facet power counting may miss a narrow region.
kind: multiscale
field: Asymptotic analysis of Feynman integrals
status: tested-only
checked: CHECKED by Codex the cycle denominator, an exact winding variant, the singular-face condition and the bubble power.
source: https://arxiv.org/pdf/2612.41201v1 Eqs. (2)–(14), pp. 2–4, continuation and sign test pp. 4–5, caveats pp. 5–6
found: 2026-12-26
---

## Statement

**ARGUED and tested by the paper.** For a polynomial $G(x,\lambda)=\sum_\alpha c_\alpha(\lambda)x^\alpha$ with coefficients meromorphic at zero, consider the twist $\Phi=x^\nu G^{-d/2}$ against $\prod_i dx_i/x_i$. Take generic powers and $d\ne0$. Follow isolated critical branches off $x_i G=0$ satisfying
$$x_i\partial_i G=(2\nu_i/d)G.$$
Assume nondegenerate log Hessian $H_{ij}=(x_i\partial_i)(x_j\partial_j)\log\Phi$ along each branch. Record $w_i=\operatorname{ord}_\lambda x_i$, $g=\operatorname{ord}_\lambda G$, $h=\operatorname{ord}_\lambda\det H$. Track the solutions once counterclockwise around zero. On a cycle of length $q$, each order belongs to $q^{-1}\mathbb Z$. The paper estimates these orders from slopes against $\log|\lambda|$, rounds to this grid, then groups equal triples across cycles. The conjectured starting power is $\nu\cdot w-dg/2-h/2$. Class size is proposed to count independent master integrals before symmetry identifications.

## Why it works

**CITED** Puiseux theorem. Take a punctured disc where the tracked solutions form a finite unramified covering and every observed function $F=x_i,G,\det H$ is finite and nonvanishing. On a cycle, writing $\lambda=t^q$ makes $F=t^k U(t)$ with $k\in\mathbb Z$ and $U$ holomorphic and nonzero throughout the lifted disc, including at zero. All conjugate branches have order $k/q$. A fitted slope is safe to round only with error strictly less than $1/(2q)$.

**CHECKED variant derived here.** Follow one branch for $q$ turns of $\lambda$ and compute the winding of $F$ about zero. This is exactly $k$, since $t$ makes one turn and $U$ has winding zero. Divide by $q$. For a rigorous numerical version, prove the disc hypotheses, certify the permutation and enclose each image arc in a convex set missing zero. Chords through the endpoints have the same winding by straight-line homotopy. Enclosed endpoints may be replaced by shared representatives in adjacent enclosures. A hidden zero inside the loop invalidates the count even if the path itself avoids zero.

**CHECKED sign test.** Put $g_w=\min_\alpha(\operatorname{ord}c_\alpha+w\cdot\alpha)$, $G_w(y)=[\lambda^{g_w}]G(\lambda^wy,\lambda)$. If $g>g_w$, the nonzero leading vector $y_0$ solves $G_w=\nabla G_w=0$ by the critical equations. For each candidate order below $g$, form a real constant combination of $G$ and $x_i\partial_iG$ after scaling. Set all lower coefficients to zero and require the coefficients at this order to be nonnegative with sum one. Feasibility excludes $y_0>0$ since the combination must be a constant times $G$ on the branch.

For $G=x_1+x_2+(x_1-x_2)^2+4\lambda x_1x_2$, equal powers $\nu$ with $d>0$, $d/4<\nu<d/2$, the diagonal saddle is $x_1=x_2=t=(4\nu-d)/(4(d-2\nu)\lambda)$. There $g_w=-2$, $g=-1$. Log-coordinate common dilation has curvature of order one, while opposite dilation has magnitude proportional to $(2t+8t^2)/G$, of order $\lambda^{-1}$, giving $h=-1$. Independently put $x_1+x_2=\lambda^{-1}s$, $x_1-x_2=\lambda^{-1/2}u$. Locally for $s$ bounded away from zero and $s,u$ bounded, the logarithmic measure costs $\lambda^{1/2}$ and $G=\lambda^{-1}(s+s^2+(1-\lambda)u^2)$. The resulting power $d/2-2\nu+1/2$ agrees.

## Limits

The existing library entry pinch-hessian explains the power under a nonsingular local chart. The cycle test does not produce that chart. Positive-pinch-test treats affine singular components. Coalescing leading saddles can invalidate Gaussian width. Resonance can introduce logs. A positive limit need not contribute to a given contour. I did not replay continuation or integral reductions. Monodromy eigenvalues of the integral differential equations see powers only modulo integers.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Untested diagnostic for the short-distance comparison. In a fixed parametric perturbative integral compute the signed initial form and its gradient before claiming that facets exhaust regions. A strictly positive face on the positive torus kills that hidden-region candidate. There is no fixed finite polynomial family or uniform remainder here for the full lattice pressure.
- ARGUED · General expansion by regions (2026-12-26) — test whether the contributing integration cycles admit a uniform local normal form at every distinct leading saddle, especially at coalescence. Open.
