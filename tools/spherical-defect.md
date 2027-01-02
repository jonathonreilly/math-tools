---
name: Poisson correction for a spherical set difference
does: Convert equal-area mismatch into a gradient with balanced moments and a signed axial error.
use_when: A cap comparison fails because the competing set extends past a hemisphere.
kind: comparison
field: Spectral geometry
status: proved
checked: Codex checked the cubic cancellation, the sign of the self-interaction and the angular integral.
source: https://arxiv.org/pdf/2612.36085v1 pp. 5–6 and 11, Lemmas 2.2 and 4.2
found: 2026-12-28
---

## Statement

PROVED · On the unit two-sphere with ordinary area, put $z=x\cdot\xi$, $|\xi|=1$. For bounded real mean-zero $f$ let $\Delta h=f$ with $\Delta z=-2z$ and $\int h=0$. Put $Y=\nabla h$ as an ambient vector, $G=Y\cdot\xi$, and let $D$ differentiate its ambient components. Then
$$\int |DY|^2=\int f^2,\quad\int fY=0,\quad \int f(2G^2-(1-z^2)|Y|^2)=0.$$
For $f=1_S-1_B$, $B\subset\{z>a\}$, $S\subset\{z\le a\}$ measurable of equal area, $-1<a<1$, and nondecreasing $0\le L(z)\le A$ on the upper part,
$$\int_B L(z)G\le \tfrac A2\left(\int_B(z-a)+\int_S(a-z)\right).$$
CHECKED · This last form abstracts the paper's $L=z(R-1)$, $A=a\ge0$. Subtract $Y$ from an extended reference trial map. Its divergence cancels the signed defect and its integrals on the two pieces agree.

## Why it works

The Ricci term in integrated Bochner equals the cost of the normal derivative component. For $\int fG$, integration by parts gives $-\int\nabla |Y|^2\cdot\nabla z/2+\int z|Y|^2=0$. CHECKED · In $s=\operatorname{arctanh} z$ and longitude $v$, the cubic integrand including area becomes $(h_{ss}+h_{vv})(h_s^2-h_v^2)$. The pure cubes integrate out and the mixed terms give opposite $2\int h_s h_v h_{sv}$. Smooth approximation in $H^2$ suffices by $H^1\subset L^4$.

The axial Green kernel against $f$ is $(z_x-z_y)/(4\pi(1-x\cdot y))$. On $B^2$ symmetrization leaves minus a product of ordered differences. On $B\times S$ the full longitude integral is $1/2$ since $(1-uv)^2-(1-u^2)(1-v^2)=(u-v)^2$. Hold the point farther from the cutting latitude fixed in height distance. The other height ranges over at most that distance. Sum both choices.

## Limits

The kernel costs at most a constant times inverse chord distance, locally integrable. Both the cubic cancellation and full-circle constant use dimension two. I did not verify all radial ODE bounds or the entire eigenvalue comparison.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use seen. Replacing the sphere by the SU(2) group manifold changes the dimension and the Bochner coefficient. Test any proposed reduction on functions with nonzero variation along the discarded circle.
