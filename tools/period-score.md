---
name: Period doubling as a two-slice likelihood ratio
does: Localizes a rapid change of thermal purity in the slow spectrum of one centered energy density.
use_when: The differentiated partition functions have different time periods and the relevant momentum is zero.
kind: comparison
field: Statistical mechanics
status: proved
checked: Codex derived the identity and cost, checked two cyclic laws by enumeration and proved the finite power inequality in work/Checks.lean.
source: https://doi.org/10.5281/zenodo.25555955 §2 and https://doi.org/10.5281/zenodo.25556016 §2 for the generators, local astra-2787 §17 for the slab, coverage/su2-lattice-2026-12-notes.md §1 for the result
found: 2027-01-01
---

## Statement

CHECKED. In 4D periodic SU(2) Wilson theory use $H=\sum_p\operatorname{tr}U_p/2$, density proportional to $e^{\beta H}$, time $s=2k\ge4$, fixed spatial periods at least four with $N$ sites, $V=sN$. Write $K_j$ for the kernel of the $j$th power of spatial half-weight physical transfer, $Z_j$ for its trace. With $A$ the time-$s$ law set
\[
 p=2\log Z_s-\log Z_{2s},\quad W=\frac{Z_s K_{3k}(X_0,X_k)}{Z_{2s}K_k(X_0,X_k)},\quad f=(H-E_AH)/V .
\]
Then $p'/(2V)=E_A[(1-W)f]$ and $E_A(W-1)^2=D=Z_s Z_{3s}/Z_{2s}^2-1\le e^{p/2}-1$. With $\mathcal H$ the sum of unit-rate single-link redraw residuals on $A$ and $a,\beta>0$,
\[
 |p'|\le2V\sqrt D\sqrt{\|{\bf1}_{(0,a]}(\mathcal H)f\|_2^2+
 \min(36,6/\beta^2)/(Va)} .
\]

## Why it works

The two endpoint densities are $K_k^2/Z_s$ and $K_kK_{3k}/Z_{2s}$. Their squared ratio integrates by cancellation. The power inequality on $w_i=\lambda_i^s/Z_s$ is $(\sum w_i^3)^2\le(\sum w_i^2)^3$. The slab score $(kN)^{-1}\partial_\beta\log K_k$ is the prediction of $H/V$ in the short box by reflection, and its mean in the long box is the long energy per site by translation.

For a six-staple sum of length $r$ the incident score has conditional variance $r^2\operatorname{Var}_t X$, $t=\beta r$, $X$ a tilted quaternion coordinate. This variance is at most $r^2/4$ by the coefficient ratio for the spherical integral. Also $Y=t(1-X)$ has density proportional to $e^{-y}\sqrt{y(2t-y)}$. Integration by parts gives $\operatorname{Var}Y=EY-\operatorname{Cov}(Y,Y/(4t-2Y))\le EY\le3/2$. Sum over $4V$ links and split the spectral measure at $a$. Cauchy gives the displayed bound.

## Limits

The tilt-cost constants are SU(2)-specific. The likelihood identity also holds on the circle. A rapid rise need not occur in sectors visible to momentum-difference tests.

## Tried on

- Wilson band $l=1/100$ to $h=\log(7/6)$ (2027-01-01), CHECKED. For width $w$ let $J=\int_l^h (e^{p/2}-1)^{-1/2}\,dp$. At one point simultaneously for every $R>0$, squared weight at rates through $R/V$ is at least $J^2/(4V^2w^2)-\min(36,6/\beta^2)/R$. This follows by the mean value theorem applied to the primitive. Centering the translation average of $r_e E_{\beta r_e}X$ over all links gives $(I-\mathcal H/4)f$, so the same modes are visible in the staple observable.
