---
name: Adversarial moment backgrounds from annulus interpolation
does: Construct two positive atomic backgrounds masking a displaced atom in every raw moment at once.
use_when: Near an endpoint the same unknown positive mass can offset many very accurate measurements.
kind: counterexample
field: Approximation theory
status: proved
checked: CHECKED by Codex for signs, total variation, tail scaling and the overlap construction
source: https://hexagonmath.org/2612.07458v1 §§1 and 8, outer Fourier integral and inner cardinal weights
found: 2026-12-28
---

## Statement

PROVED. Fix $0<b<1$ and $u$ in a compact subinterval of $(0,\infty)$. Write $\delta=e^{-L}$ and $a=b+u/L^2$. Use the conformal map $\phi$ from the unit disk slit along $[0,b]$ to $\rho<|\zeta|<1$ taking $(b,1)$ to the positive radius. Put $\ell=-\log\rho$, $t=\log(\phi/\rho)$, $Z(t)=\phi^{-1}(\rho e^t)$, and $t_u=t(a)$. For a fixed sufficiently large $A$ and large $L$, put
\[
 m=\lfloor(L-\tfrac13\log L+A)/\ell\rfloor,\qquad
 \theta_j=j\pi/m,\quad x_j=\cos\theta_j,\quad z_j=Z(\mathrm i\theta_j)
 \qquad(0\le j\le m).
\]
Use the boundary values on a single bank. Let $\mathcal L_i(x)=\prod_{j\ne i}(x-x_j)/(x_i-x_j)$. Then
\[
 \beta=\sum_i[\mathcal L_i(\cosh t_u)-1_{i=0}]\delta_{z_i},
 \quad \beta^\pm([0,b])=\tfrac12(\cosh(mt_u)-1),\quad
 \sup_{k\ge0}|a^k-b^k-\int z^k\,d\beta|\le C e^{-A}\delta .
\]
Here $\beta^\pm$ are the two positive Jordan parts. The constant is uniform in fixed $A$ once $L$ is sufficiently large depending on $A$. For a signal mass $w\in(0,1)$ and background allowance $B=1-w$, choose $A$ with $wCe^{-A}\le2$. If $w(\cosh(mt_u)-1)\le 2B$, use $w\delta_b+w\beta^+$ and $w\delta_a+w\beta^-$. Their common midpoint record costs at most $\delta$ per coordinate.

## Why it works

CHECKED. The weights sum to zero. At $Y>1$ the cardinal signs alternate and $\mathcal L_0(Y)>1$. Interpolate $T_m$ with $T_m(x_i)=(-1)^i$ to get the total variation exactly. Since reflection makes $Z(t)^k$ even, modes up to $m$ form a polynomial in $\cosh t$, hence cancel for every $k$.

PROVED. Write $Z(\ell+\mathrm i\theta)=e^{\mathrm i\varphi(\theta)}$. Mode $j>0$ is $e^{-\ell j}$ times the mean of $\exp(\mathrm i(k\varphi-j\theta))$. The slit Poisson kernel implies that $\varphi''$ has only simple zeros. Integrate by parts for $k\|\varphi'\|_\infty\le j/2$. Otherwise remove neighborhoods of radius $k^{-1/3}$ of the zeros and use the second derivative estimate on the rest. This saves $j^{-1/3}$ uniformly in $k$. Since $t_u=O(1/L)$ the tail costs $O(m^{-1/3}e^{-\ell m})$. CHECKED the floor costs at most $e^\ell$ and the power cancels the logarithmic discount in $m$.

## Limits

The signed weights alone need the positive mass and noise budgets above. I did not independently derive the conformal map estimates. Coupled noise or prescribed background structure can preclude these records. CHECKED that exact total mass one alone does not help here. Add identical positive mass at zero to fill both budgets equally.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open. A proposed lower bound on the gap from one autocorrelation should first rule out these two positive transfer measures with different top atoms at fixed physical time. If both fit the certified interval data, scalar positivity and that error model are insufficient. These are abstract spectral measures. Their realization in gauge theory is unknown.
