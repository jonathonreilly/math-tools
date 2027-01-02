---
name: Maximal correlation for two live Wilson links
does: Controls nonlinear correlation of two sphere spins uniformly in both external fields.
use_when: Two free SU(2) links share one face, with the rest of the field held arbitrary.
kind: bound
field: Probability and lattice gauge theory
status: proved
checked: Codex read the paper and retained the increasing Bessel ratio to sharpen its coefficient.
source: https://doi.org/10.5281/zenodo.25558250 Theorem 1 and Lemmas 2–4
found: 2027-01-01
---

## Statement

PROVED with $b=\beta$ in the source. CHECKED stronger form. Give $(X,Y)\in S^3\times S^3$ product Haar tilted by $\exp(\beta X\cdot OY+\alpha\cdot X+\gamma\cdot Y)$, $O$ orthogonal, arbitrary real fields and $\beta\ge0$. Let $b=\beta I_2(\beta)/I_1(\beta)$ with $b=0$ at zero. For every real $L^2$ function,
\[
 \operatorname{Var}(E[f(X)\mid Y])\le b E\operatorname{Var}(f(X)\mid Y),\qquad
 \rho^2\le b/(1+b),\qquad b\le\min(\beta,\beta^2/4).
\]

## Why it works

CHECKED. Absorb $O$. Let $J_d(k)$ integrate a tilt of strength $k$ on $S^{d-1}$ and $r_d=(\log J_d)'$. For $F_d(z)=J_d(\sqrt z)$ the ratio of the $j$th coefficients of $F_d'$ and $F_d$ is $1/[4(j+d/2)]$. As $z$ increases the normalized weights in the quotient move to larger $j$, so $\log F_d$ is increasing concave. The maximal Fisher covariance is the transverse $r_d(k)/k$, decreasing from $1/d$, while $r_d$ itself increases by the axial variance.

Take $t=\hat\alpha\cdot Y$ (any axis at zero field), $R=\sqrt{1-t^2}$ and $k=|\alpha+\beta Y|$. The key marginal inequality is $\operatorname{Var}g\le E R^2|\nabla g|^2$. The axial density is proportional to $R e^{\gamma_\parallel t}J_4(k)J_3(z)$, $z=|\gamma_\perp|R$. By the concavity just proved, negative log curvature is at least $(1+t^2)/R^4$.

On the remaining unit two-sphere with tilt $z$ the Poincaré constant is at most $1/2$. In axial coordinate $x$, $r^2=1-x^2$, the mode $m\ge1$ generator is $L_m=r^2\partial_x^2+(zr^2-2x)\partial_x-m^2/r^2$. With $a=m/(2m+2)$ and $h=r^m e^{-azx}$, $-L_m h/h=m(m+1)+a(1-a)z^2r^2$. Integrate the square after division by $h$ with vanishing polar flux. At $m=0$ differentiate the eigenfunction equation and put $g'=e^{-zx/2}\psi$. Integration against $r^2 e^{zx}g'$ cancels the $2zx$ potential, leaving $\int[r^4\psi'^2+(2+z^2r^2/4)r^2\psi^2]$.

Put $A=R^2\|\partial_t g\|_{2,\rm fiber}$ and $B=\|\nabla_\omega g\|_{2,\rm fiber}$. Differentiating the fiber mean costs $R^2|\bar g'|\le A+|t|B/\sqrt2$ by $z'=-zt/R^2$ and $z^2(\log J_3)''\le1$ from $J_3=\sinh z/z$. Apply the axial Brascamp–Lieb inequality after fiber variance decomposition. The integrand is at most $B^2/2+(A+|t|B/\sqrt2)^2/(1+t^2)\le A^2+B^2$ by completing the square.

Finally $\nabla E[f\mid Y]$ is the tangential projection of $\beta\operatorname{Cov}(X,f\mid Y)$. Since $k\ge\beta R$, the variance coefficient is at most $R^2\beta^2r_4(k)/k\le\beta R r_4(\beta R)\le b$. This last retention is the sharpening.

## Limits

It assumes one bilinear orthogonal coupling. For two projections of the same link use [the rotation estimate](rotation-predictor-su2-lattice-2026-12.md). With circle spins, opposite fields $2\beta a e,-2\beta a e$, $0<a<1$, force two equal-sign transverse maxima, and sign mismatch has exponentially small probability at large $\beta$.

## Tried on

- Wilson heat bath (2027-01-01), CHECKED. At $\beta=1$ the squared correlation is at most $1/5$. Even the zero-field linear correlation exceeds $1/8$, which rules out closing a sum of 18 identical worst-case bounds.
