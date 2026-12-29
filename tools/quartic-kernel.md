---
name: Correct a heat weight before cutting it off
does: Absorbs a curvature error at every parabolic distance while retaining a square of the flow defect.
use_when: A radial Gaussian has an error of size curvature times distance squared divided by time.
kind: bound
field: Geometric analysis
status: proved
checked: Codex expanded the operator, the polynomial slack and the cutoff absorption. Hessian comparison is imported. No independent extension across singular times.
source: https://doi.org/10.5281/zenodo.25643140 §2.2, Proposition 2.5, pp. 9–10.
found: 2026-12-28
---

## Statement

**PROVED.** On the smooth portion of a surface moving with mean curvature vector $H$ in a smooth Riemannian three-manifold take $r=d(x,x_0)$ and $\tau=t_0-t>0$. Work on $r<r_0$ below injectivity radius with $Kr_0^2\le1/100$, $K\ge0$, and
$|\operatorname{Hess} r^2(e,e)-2|\le Kr^2$ for every unit vector. The paper uses **CITED** distance comparison for $|\mathrm{Sec}|\le K$ and injectivity radius at least $8r_0$.

Set
$$
f=r^2-Kr^4,\quad w=(4\pi\tau)^{-1}e^{-f/(4\tau)+16K\tau},\quad
V=(\nabla f)^\perp/(4\tau),\quad L^*=-D_t-\Delta_M+|H|^2
$$
where $D_t$ follows the normal flow. Then $L^*w\ge w|H+V|^2$. Let $\psi=\varphi(r/r_0)^4$ for a smooth cutoff in $[0,1]$ equal to one through $1/2$ and zero from $3/4$ onward. For $0<\tau\le r_0^2$,
$$
L^*(\psi w)\ge\tfrac12\psi w|H+V|^2-C\tau^{-2}e^{-r_0^2/(20\tau)}
\mathbf1_{\{r_0/2\le r\le3r_0/4\}} .
$$
$C$ depends only on bounds for the first two cutoff derivatives.

## Why it works

**CHECKED.** The two appearances of $H$ in differentiating along the flow and tracing the ambient Hessian complete the square. The remainder after dividing by $w$ is
$$
\frac{4f-(f')^2}{16\tau^2}+16K+
\frac{\operatorname{tr}_{TM}\operatorname{Hess} f-4}{4\tau}.
$$
The first numerator equals $Kr^4(12-16Kr^2)$. For the trace use $(1-2Kr^2)\operatorname{Hess} r^2-2K\,d(r^2)\otimes d(r^2)$. The loss is at most $20Kr^2$. Hence the remainder dominates $K(x^2/2-5x+16)\ge 7K/2$ for $x=r^2/\tau$.

The cutoff adds $-2w\langle\nabla\psi,H\rangle$. Substitute $H=(H+V)-V$ and spend half the square. The loss divided by $w$ is bounded by a constant times $|\nabla\psi|^2/\psi+|\operatorname{Hess}\psi|+r|\nabla\psi|/\tau$, at most $C/\tau$ on the annulus. There $f\ge0.99r_0^2/4$ and $16K\tau\le0.16$, giving the stated tail.

## Limits

**CHECKED.** The sign of the quartic matters. Reversing it makes $4f-(f')^2$ negative at small positive $r$. Past the injectivity scale this calculation supplies no smooth weight. Global monotonicity also needs control of the area in the annulus.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use seen.** The natural comparison is a localized continuum flow energy. A flat base has $K=0$ already. Failure to obtain a signed term for connection curvature, or a positive change of size one per lattice scale, ends the proposed transfer to the torus free energy.
