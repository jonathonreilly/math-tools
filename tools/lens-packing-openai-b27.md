---
name: Conformal boundary samples and feasible simplex packing
does: Converts a holomorphic zero into an active-basis probability bound and a polar volume deficit.
use_when: A finite spanning list of strip normals parametrizes vertices while a planar conformal map can prescribe a boundary marginal.
kind: comparison
field: Convex geometry and several complex variables
status: proved
checked: Codex checked the flux normalization, lens law, radial substitution and packing by hand from the primary argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-symmetric-Mahler-conjecture-and-its-equality-cases-September-22-2026/paper.pdf §§3–6, lens, mass, feasibility and simplex identity
found: 2026-12-26
---

## Statement

**PROVED.** Let $d\ge1$ and let nonzero real rows $b_1,\dots,b_m$ span $(\mathbb R^d)^*$. For any conformal bijection $F$ from the unit disk onto a bounded domain $D$, continuous on the closed disk with $F(0)=0$, solve $b_i Z=F(e^{i\theta_i})$ for each independent $d$-set $I$ of rows, using independent uniform angles. If $P_I$ is the probability that $b_j Z\in\overline D$ for every row, then $\sum_I P_I\ge1$.

For the real identity first reduce to pairwise nonproportional rows by retaining a largest normal on each line. Set $A=\{X:|b_iX|\le1\}$, $C=A^\circ=\operatorname{conv}\{\pm b_i\}$ and
\[
 F(z)=\frac8{\pi^2}\sum_{j\ge0}\frac{(-1)^j z^{2j+1}}{(2j+1)^2},
 \qquad h(t)=\Re F(e^{i\pi t/2})\quad(-1\le t\le1).
\]
For $X\in\operatorname{int} A$ take the constraints $|b_iY|\le h(b_iX)$. Form $\Sigma_X$ by adjoining for each simultaneously tight signed basis the simplex spanned by zero and its signed normals. Then
\[
 1\le\sum_I P_I=\frac{d!}{4^d}\int_A|\Sigma_X|\,dX
 \le\frac{d!}{4^d}|A||C|,\qquad
 \int_A|C\setminus\Sigma_X|\,dX\le |A||C|-4^d/d!.
\]

## Why it works

**PROVED** mass input. For holomorphic $f:U\subset\mathbb C^d\to\mathbb C^m$ with only zero $0$, homogeneous leading vector of degree $k\ge1$ nonvanishing off zero, and compact sublevels $\{\tau=|f|^2\le s\}\Subset U$ for $0<s<1$, the integral of the sum of squared maximal complex Jacobian minors on $\tau<1$ is at least $(\pi k)^d/d!$. Use $d^c=i(\bar\partial-\partial)/4$. On regular levels Stokes identifies $s^{-d}\int_{\tau<s}(dd^c\tau)^d$ with the flux of $\alpha=d^c\log\tau$, namely $\int\alpha\wedge(d\alpha)^{d-1}$. Positivity of $dd^c\log\tau$ bounds this below by the small-sphere limit. For homogeneous leading vector $H$ interpolate from $k\,d^c\log|z|^2$ by adding $t\,d^c\log(|H|^2/|z|^{2k})$. The added form and all interpolated curvatures annihilate $iz$ by dilation and phase invariance. The derivative of flux therefore vanishes. **CHECKED** radial flux is $k^d d!$ times the complex unit ball volume, $(\pi k)^d$. Cauchy–Binet divides by $d!$ to give the minor bound.

Apply to $f_i=(F^{-1}(b_i z))^k$ on the simultaneous inverse domain. A basis bounds the preimages of smaller closed disks. For minor $I$ change to inverse coordinates $u_i$, drop the other terms from the sum-of-squares restriction but retain domain membership. With $u_i=\rho_i^{1/k}e^{i\theta_i}$ the radial weight becomes $k\rho_i\,d\rho_i\,d\theta_i$. After division by $k^d$ reverse Fatou on the unit ball bounds each limsup by $(\pi^d/d!)P_I$.

For this lens $w=\arctan z$, $|\Re w|<\pi/4$ gives $\Re(1+zF''/F')=\Re(\sin(2w)/(2w))>0$ by the signs of the real and imaginary parts. Thus images of concentric circles turn strictly once, proving convex univalence. The boundary height runs at speed $2/\pi$ on either semicircle with independent fair side. Since $h''(t)=-\sec(\pi t/2)$, any extra nonproportional row combines two independent phases with nonparallel tangents almost surely. Its boundary tie is null. Each signed basis contributes density $|\det B_I|/4^d$, whereas the simplex has volume $|\det B_I|/d!$. Its interior functionals expose the same unique vertex, giving disjoint interiors.

## Limits

The first assertion allows proportional rows. The packing identity needs the reduction and the specified boundary law. A small integrated deficit need not bound the deficit at a chosen direction. The median argument needs a separate compactness step. No nonsymmetric extension follows here.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. Linear strips omit noncommuting holonomy constraints, and the resulting volume bound has no scale comparison.
- Viterbo volume inequality (2026-12-26) — **ARGUED, untested beyond the polar setting.** Try to give the boundary samples a symplectic realization. Multiple covering of one normal cone would lose the sharp factor.

