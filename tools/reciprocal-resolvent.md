---
name: Reciprocal inertia under column updates
does: Preserve a one-positive-eigenvalue condition through nonnegative resolvent elimination and obtain a squared distance at a boundary.
use_when: Green or transfer kernels are strictly positive and a rank-one change uses a column of the current kernel.
kind: algebraic
field: Potential theory and spectral geometry
status: proved
checked: CHECKED by Codex for normalization, Schur powers, the border and two SU(2) countertests. Continuum limit estimates not fully audited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Strict-hot-spots-and-absence-of-interior-critical-points-on-smooth-simply-connected-planar-domains-September-24-2026/main.pdf §5.1–5.4, regularization, finite update and bordered limit
found: 2026-12-22
---

## Statement

**PROVED** Write $M^{[-1]}$ for entrywise reciprocals. Suppose $M$ is finite real symmetric with strictly positive entries and $M^{[-1]}$ has at most one positive eigenvalue counting multiplicity. For any index $z$ and $c\ge0$, the same is true after
\[
 M\longmapsto M+c M_{\cdot z}M_{z\cdot}.
\]
Hence if $W$ is nonnegative diagonal and $\|W^{1/2}MW^{1/2}\|_{\rm op}<1$, the same holds for $M+MWM+MWMWM+\cdots$. Also, if a limiting reciprocal matrix $\left(\begin{smallmatrix}B&l\\l^t&0\end{smallmatrix}\right)$ has this inertia, $B_{ii}=0$, $l_i=1/K_i>0$ and $B_{ij}=1/N_{ij}>0$ off diagonal, then $D_{ij}=K_iK_jB_{ij}$ is conditionally negative, meaning $a^tDa\le0$ whenever $\sum a_i=0$.

## Why it works

**CHECKED** Scale by the old column to get $H_{ij}=M_{iz}M_{zj}/M_{ij}$. Row and column $z$ equal $b=M_{zz}$. Their Schur complement is nonpositive, so $U=b\mathbf1\mathbf1^t-H\succeq0$ with $|U_{ij}|<b$. Using the same scaling on the new reciprocal gives $H/(1+cH)$ entrywise. Its difference from the constant kernel, in the order constant minus new, is
\[
 \frac b{1+cb}-\frac{H_{ij}}{1+cH_{ij}}
 =\sum_{n\ge0}\frac{c^n U_{ij}^{n+1}}{(1+cb)^{n+2}} .
\]
Each entrywise power is positive semidefinite. To add a node of weight $w$ to the paths already summed, count its internal visits. This gives $c=w/(1-wM_{zz})$, with positive denominator by finiteness and positivity. Use the updated column at each step. For the border, any $x\perp l$ with $x^tBx>0$ would give a second positive direction by taking a vector $y$ with $l^ty\ne0$, making it $B$-orthogonal to $x$, and choosing a large signed final coordinate. Substitute $x_i=K_i a_i$.

**PROVED · Disk initialization.** For $h=|x-y|^2/[(1-|x|^2)(1-|y|^2)]$ put $L=1/\log(1+1/h)$ with $L(0)=0$, $f=h+1/2-L$. The reciprocal regularization $4\pi[L+\epsilon f]$, $0<\epsilon\le1$, has the required inertia. Indeed $h+1/2$ is diagonally congruent to a rank-one positive kernel minus $2x\cdot y$. The log-mean formula gives $f=\int_0^1\mathbb E_\alpha[r(1-r)/(h+r)]d\alpha$ where $r=(1+v)^{-1}$ and $v$ has density proportional to $v^{\alpha-1}/(1+v)$ on $(0,\infty)$. Expand $1/(h+r)$ in nonnegative powers of the disk Gram kernel $1/(1+h)$. For nonnegative subcritical potential, take positive quadratures at fixed regularization and compact support, remove regularization, take the radial boundary limit, then exhaust the support.

## Limits

An arbitrary rank-one perturbation need not fit. Entrywise positivity alone does not give the inertia hypothesis. The zero-diagonal border arises from the divergent Green diagonal. It cannot simply be imposed on a finite transfer matrix.

## Tried on

- **CHECKED · SU(2) Wilson kernel (2026-12-22), failed already after conjugacy averaging.** Write a unit quaternion as $(\cos t,\sin t\,n)$ with $n$ uniform on $S^2$. Averaging $\exp(\beta\,\Re\mathrm{tr}(UV^*)/2)$ over relative axes gives
\[
 M(t,u)=e^{\beta\cos t\cos u}\frac{\sinh(\beta\sin t\sin u)}{\beta\sin t\sin u}
\]
with quotient one at zero, by integrating a uniform dot product on $[-1,1]$. At angles $0,\pi/2,\pi$, put $s=\sinh\beta/\beta$. The reciprocal restricted to the normalized symmetric endpoint vector and the middle vector is $\left(\begin{smallmatrix}2\cosh\beta&\sqrt2\\ \sqrt2&1/s\end{smallmatrix}\right)$. For every $\beta>0$ its determinant is positive since $\beta\cosh\beta-\sinh\beta$ starts at zero with derivative $\beta\sinh\beta>0$. Both directions are positive. Even replacing the diagonal by zero and using $K_i=M(\pi/2,t_i)$ gives $a^tDa=2(e^\beta-4s)>0$ for $a=(1,-2,1)$ and $\beta\ge2$. This is a one-link class kernel. The full spatial gauge projection and blocked transfer could behave differently.
- **ARGUED · Hot spots beyond the disk setting (2026-12-22), untested.** For another domain test finite Green reciprocal inertias before deriving a multiplier formula. A second positive direction rules out this initialization.
