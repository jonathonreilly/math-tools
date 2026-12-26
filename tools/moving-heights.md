---
name: Fractional compactness on measures flattening to a plane
does: Preserve second moments of moving functions without identifying their domains by maps.
use_when: Weak convergence of the background measure could hide oscillations of a rescaled error.
kind: local-to-global
field: Geometric measure theory
status: proved
checked: CHECKED by Codex by a cell variance calculation, order of limits and tail exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Riesz-transforms-and-uniform-rectifiability-in-higher-codimension-September-24-2026/paper.pdf §4 compactness lemma, §5 weighted affine rigidity, §6 polarization
found: 2026-12-22
---

## Statement

**PROVED** Fix $1\le n<d$, an isometry $e:\mathbb R^n\to\mathbb R^d$ onto a linear plane and $q>0$. Positive Radon measures $\mu_j$ converge vaguely to $\nu=q e_\# dx$, their support diameters tend to infinity, $\mu_j(B(x,r))\le Gr^n$ everywhere and $\mu_j(B(x,r))\ge cr^n$ on the support for $0<r\le\operatorname{diam}\operatorname{supp}\mu_j$, with common $G,c>0$. For each of finitely many real functions $w_j$ assume on every fixed centered ball $B$ the uniform bound
$$
 \sup_j\left(\int_B w_j^2d\mu_j+
 \iint_{B^2}\frac{|w_j(x)-w_j(y)|^2}{|x-y|^{n+1}}d\mu_j(x)d\mu_j(y)\right)<\infty .
$$
Ignore the diagonal. Along one subsequence there are limits $v\in L^2_{\rm loc}(\nu)$ with $w_j\mu_j\to v\nu$ and $w_j^2\mu_j\to v^2\nu$ against continuous compact tests.

**PROVED** For any such $v$ in plane coordinates, if $\int|v|(1+|x|)^{-n-2}dx<\infty$ and $\int v\,\mathcal Lg=0$ for every smooth compactly supported mean-zero $g$, then $v$ is affine almost everywhere. Here $\mathcal Lg=\tfrac12\int(2g(x)-g(x+h)-g(x-h))|h|^{-n-1}dh$.

## Why it works

**CHECKED** Lower growth forces every bounded piece of support into a shrinking tube. In a fixed projected box, truncate at a ball strictly containing the plane box. For each fixed grid size $h$ the cells eventually have mass $\ge q h^n/2$ and support diameter $\le(\sqrt n+2)h$. The within-cell variance identity costs at most $(\sqrt n+2)^{n+1}h/q$ times the cell double energy. Disjoint squares remove the cell count. Diagonalize cell means first, then refine. Cauchy applied to $(w_j-P_j)(w_j+P_j)$ for cell averages $P_j$ recovers the squares.

**PROVED** Mean subtraction improves the far kernel by one power, extending the equation to mean-zero Schwartz tests. Divide by the symbol $c_n|\xi|$ away from zero. The transform is point-supported, so $v$ is polynomial. **CHECKED** A degree $k$ leading part gives radial tail $r^{k-3}dr$ on a cone, excluding even degree two.

## Limits

**ARGUED** Use only continuous representatives for comparisons across measures. The weak equation is an extra hypothesis. I did not check the full Riesz-transform argument producing its uniform exterior bounds.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use on the growing link space. For fixed projected observables check that the limit is flat and the fractional energy is uniformly bounded. A diffuse nonlinear limit invalidates this version.
