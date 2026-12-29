---
name: Six unit densities from two complex orbitals
does: Transfer a one-density Coulomb inequality to the exchange of two orthogonal orbitals by equalizing three channel norms.
use_when: A rank-two projector has a three-component real polarization field of pointwise length equal to the density.
kind: comparison
field: Mathematical physics
status: proved
checked: CHECKED by Codex by reconstructing the six densities and giving a calculus proof of the scalar bound with Lean 4.36.0 integer comparisons.
source: https://doi.org/10.5281/zenodo.25652388 §7.1, p. 17, Li comparison, scalarS54 and balance
found: 2026-12-26
---

## Statement

**PROVED** in the paper, following Li. Let $J(f)=\frac12\iint f(x)f(y)/|x-y|$ on $\mathbb R^3$ and suppose $J(f)\le C\int f^{4/3}$ for each nonnegative unit-mass $f\in L^1\cap L^{4/3}$. For complex orthonormal orbitals $\psi_0,\psi_1$ let $\gamma(x,y)=\sum_i\psi_i(x)\overline{\psi_i(y)}$, $\rho=\gamma(x,x)\in L^{4/3}$. Then $\frac12\iint |\gamma(x,y)|^2/|x-y|\le C\int\rho^{4/3}$.

## Why it works

**CHECKED.** Let $d=(2\Re z,2\Im z,|\psi_0|^2-|\psi_1|^2)$, $z=\psi_0\overline{\psi_1}$. Then $\int d=0$, $|d|=\rho$ and $2|\gamma|^2=\rho(x)\rho(y)+d(x)\cdot d(y)$. Rotate $d$ to $g$ with $\int g_i^2/\rho=2/3$ for every $i$. The moment matrix has trace two. Pick a unit direction with average Rayleigh quotient and repeat on its perpendicular plane.

Use $f_i^\pm=(\rho\pm\sqrt3 g_i)^2/(4\rho)$, zero on $\rho=0$. Each has mass one. Their half-sums add to $3\rho/2$ and half-differences equal $\sqrt3 g_i/2$. Positivity of the signed Coulomb form gives $\sum_{i,\pm} J(f_i^\pm)\ge(3/2)(J(\rho)+\sum_iJ(g_i))$, three times the exchange. **PROVED in §7.1, CHECKED below.** For $|s|=1$ one has $\sum_{i,\pm}|1\pm\sqrt3 s_i|^{8/3}\le3\cdot4^{4/3}$. Apply at $s=g/\rho$ to bound $\sum(f_i^\pm)^{4/3}\le3\rho^{4/3}$.

**CHECKED, independent scalar proof.** Put $x_i=3s_i^2$ and $f(x)=(1+\sqrt x)^{8/3}+|1-\sqrt x|^{8/3}$. The problem is to maximize $\sum f(x_i)$ on $x_i\ge0,\sum x_i=3$. The curvature changes sign exactly once from negative to positive. Here are estimates establishing this and the stronger bounds needed below.

* On $(0,1)$ all coefficients of $x^j$ in the binomial expansion for $j\ge2$ are negative. Hence $f''<0$ and decreases. Writing $u=\sqrt x$ gives
$$
 f''(x)=\frac{2}{3u^3}\big[(2u/3-1)(u+1)^{2/3}+(2u/3+1)|u-1|^{2/3}\big].
$$
At $u=4/5$ the powers are bounded above by $3/2$ and below by $17/50$, respectively. Thus $f''(x)>-1/4$ for $0\le x\le16/25$.
* For $1<u\le4/3$, the sign of $f'''$ is the sign of $\sum_{\pm}(3-8u^2/9\pm u)(u\pm1)^{-1/3}$, positive term by term. For $4/3\le u\le3/2$ the bracket in $f''$ is at least $-2/9+(17/9)(12/25)$. For $3/2\le u\le\sqrt3<7/4$ it is at least $2(3/5)$. Both bounds give $f''(x)>1/8$. Curvature is continuous at one.

At a maximum two coordinates cannot both be strictly in the convex interval, since transferring a small amount between them would increase the sum in one direction. Equalize the two smaller coordinates by concavity. It suffices to maximize $g(x)=f(x)+2f((3-x)/2)$ on $[1,3]$. Up to $16/9$, $g''=f''(x)+f''((3-x)/2)/2$ is increasing. Beyond that point it is positive since $(3-x)/2\le 11/18<16/25$. Since $g'(1)=0$ and $g''(1)<0$, the maximum is at an endpoint. Now
$$g(3)<14.59+.436+4<3(6.349)<3\cdot2^{8/3}=g(1).$$
The power comparisons use $\sqrt3<1.7321$ and cubing. The kernel checked the cleared integer comparisons in Polarization.lean. The calculus and density argument are by hand.

## Limits

Higher-rank polarization has a different norm and additional constraints. A pointwise real three-vector alone does not guarantee zero mean.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. The Pauli decomposition is natural for the fundamental doublet. Check whether the chosen observable really gives a rank-one local spin density and whether its traceless part averages to zero in one consistent frame. Gauge averaging independent frames removes the signed term.
- Sharp exchange constant for higher rank (2026-12-26) · ARGUED, open. Try a balanced family of projections and test the scalar moment inequality on a pure state before extending the energy comparison.
