---
name: Controlling a covariant Laplacian by nearby plaquettes
does: Turn transverse fluctuations of two plaquettes into a spectral lower tail on every repeated cover and a stretched exponential bound on a paired Gaussian defect.
use_when: Each link retains a conditional spread in color space but isolated nearly commuting plaquettes defeat a pointwise bound.
kind: decay-and-gaps
field: Random operators and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand. Upgrade of LIBRARY/tools/plaquette-pinning.md using the single-link calculation in commutator-tail.md. Lean checks crossCost and blockFloor only. The papers supply motivation, with no Wilson claim.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/paper.pdf §3, face commutators (motivation only) (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/build/sections/03-support.tex#L1-L250) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/residually-finite-torsion.pdf §4, cyclic versus truncated evaluation (motivation only) (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-infinite-finitely-presented-residually-finite-2-group-October-5-2026/build/sections/shifts.tex#L150-L356)
found: 2026-12-28
---

## Statement

CHECKED reader extension. On the four-dimensional discrete torus of integer side $D\ge3$ let the reference law have Haar probability per positive SU(2) link and weight $\exp(\beta\sum_p\frac12\mathrm{Tr}\,U_p)$, $\beta\ge0$, counting one plaquette per site and coordinate plane. Allow any law whose conditional law at each link given all other links is bounded by $H\ge1$ times the reference conditional. Let $K=1+3\beta$. On every $L=jD$, $j\ge1$ integer, repeat the same links periodically. Use the real adjoint precision $A_L$ with form
$$E=\sum_{x,i}\|u_x-\mathrm{Ad}(U_{x,i})u_{x+e_i}\|^2,\qquad \lambda_L=\min\operatorname{spec}A_L.$$
Write $\lambda_*=\inf_{j\ge1}\lambda_{jD}$. For $2\le r\le D$ integral, $N=\lfloor r/2\rfloor^4$, and $0<a\le1/(HK)$,
$$
\Pr\left(\lambda_*<\frac1{2592/a+325r^2}\right)
\le D^4 2^N(HKa)^{N/2}. \tag{1}
$$
In particular $a=1/(16HK)$ gives $D^4 2^{-N}$. For any integer $1\le m\le D/2$ and $s>0$ a second bound is
$$\Pr(\lambda_*<s)\le D^4(HK C_m s)^m,\qquad C_m=16m+8(m-1)^2. \tag{2}$$
The one-site loss in (2) was cubic in $1+6\beta$ in the earlier library entry. Taking $r$ of order $\sqrt{K}$ in (1) gives a floor of order $K^{-1}$ for bounded $H$ when the exceptional probability is small.

Let $G_L=(2\pi)^{3L^4/2}(\det A_L)^{-1/2}$ and $\Psi=16\log G_D-\log G_{2D}$. For fixed $H$, $\beta=O(D^{2/5})$ and each fixed $q>0$, there exists $c>0$ such that
$$\mathbb E(e^{q|\Psi|}-1)=O(e^{-cD^{4/5}}). \tag{3}$$
For $H=1$ and $D\ge 2^{27}(1+3\beta)^2$ one has $\mathbb E|\Psi|<1/200$. Under the same asymptotic coupling bound as (3), (3) also holds when the reference law is multiplied by any **fixed finite product** $\prod_j(\det A_{jD})^{\alpha_j}$ with fixed real powers and normalized, for all sufficiently large $D$. This last statement uses [determinant-unpinning](determinant-unpinning.md) and makes no conditional density assertion for the singular tilt.

## Why it works

**CHECKED · one link.** Given the other links there are six staples, hence the reference density is proportional to $\exp(\kappa h\cdot g)$ on the unit quaternions, $\|h\|=1$, $0\le\kappa\le6\beta$. Inverting or multiplying by fixed quaternions preserves this form. For any fixed unit imaginary vector $v$, put $Z=|\operatorname{Im}g\times v|^2$. Then
$$\Pr(Z\le t\mid\text{other links})\le HKt,\quad 0\le t\le1.$$
Here is the full scalar calculation. Under Haar split $\mathbb R^4$ into the plane perpendicular to $1,v$ and its complement. The squared first radius is uniform, with independent uniform angles. If the first plane contains squared fraction $p$ of $h$, angular averaging gives factors $\sum_{j\ge0}(\kappa^2 pZ/4)^j/(j!)^2$ and the same with $1-p,1-Z$. Integrating each product uses $\int_0^1 z^j(1-z)^l dz=j!l!/(j+l+1)!$. Thus the tilted law mixes beta laws with parameters $J+1,n-J+1$, where $J\mid n$ is binomial $(n,p)$ and $n$ has weights $(\kappa^2/4)^n/(n!(n+1)!)$. Each beta variable is an order statistic of $n+1$ uniform draws and dominates their minimum. The small-ball cost is at most $(1+\mathbb En)t$. Shifting the series gives $\mathbb E[n(n+1)]=\kappa^2/4$. Apply Cauchy and the factor $H$.

**CHECKED · choose the axis after conditioning.** At a site $x$ use the positive 12 and 34 squares. Let $u,v$ be the imaginary parts of their based unit quaternions and
$$b_x=4\min_{|z|=1}(|u\times z|^2+|v\times z|^2).$$
This is the minimum sum of squared displacements under the two adjoint rotations by quaternion multiplication. If $|u|\ge|v|$ and $u\ne0$, then
$$b_x\ge4\frac{|u\times v|^2}{|u|^2+|v|^2}\ge2|v\times\widehat u|^2.$$
Indeed the minimum divided by four is the smaller eigenvalue of the two-vector Gram matrix, at least determinant over trace. Alternatively rotate $z$ to the third axis and use the polynomial inequality crossCost in [Checks.lean](../work/Checks.lean). Interchange the two vectors in the other case. Use an arbitrary axis at zero.

Thus $b_x<a$ entails one of two transverse small-ball events. For each event condition out one link of the tested square with the other axis fixed. The sum costs at most $HKa$. For $k$ sites with pairwise disjoint sets of square edges, the joint bound is $(HKa)^k$. Expand the two choices at each site before the successive conditional integrations. No independence assumption on the sites or staples is needed.

**CHECKED · retain many sites.** In every translated side-$r$ cube use the centers with offsets in $\{0,2,\ldots,2\lfloor r/2\rfloor-2\}^4$. Their squares fit and have disjoint edge sets, including across the torus seam. A union bound gives the right side of (1) for any cube having at least half its centers bad. Off this event at least $1/162$ of the sites of every such cube are good since $\lfloor r/2\rfloor\ge r/3$. The same statement holds on all the covers.

For $f_x=\|u_x\|$ on a cube $B$, let $\bar f$ be its mean and $V_B=\sum_B(f-\bar f)^2$. Sum $\bar f^2\le2f^2+2(f-\bar f)^2$ on good sites to get
$$\sum_B f^2\le324\sum_{B\ \mathrm{good}} f^2+325V_B.$$
On a line the pair formula for variance, followed by Cauchy on each segment, bounds its sum of squared deviations by $(r^2/4)\sum|\nabla f|^2$. In the box change coordinates successively between two uniform points and bound the square of four increments by four times their squared sum. This gives $V_B\le r^2\sum_{e\subset B}|\nabla f|^2$. Each scalar edge difference is bounded by the transported error. Average the inequalities over all translates, dividing the sum by $r^4$.

Telescoping around the two squares and applying Cauchy costs four times the edge energies per square. Each edge appears twice, so $a\sum_{\rm good} f^2\le8E$. This proves (1) by the Rayleigh quotient. The last scalar combination is blockFloor in [Checks.lean](../work/Checks.lean). For (2) instead try $x+2je_1$, $0\le j<m$, at every origin. Outside the event of probability $D^4(HKa)^m$ each origin can reach a good site, with at most $m$ preimages per target. Bound $f_x^2$ by twice the target square plus twice the squared path increment. Summing costs $16mE/a+8(m-1)^2 E$. Take $a=C_m s$ when $HKa\le1$, using the trivial probability bound otherwise.

**CHECKED · good spectra.** Write $\lambda=\min(\lambda_D,\lambda_{2D})$. All eigenvalues are at most 16 by the edge triangle inequality. If $\lambda\ge s>0$, $s<16$, put $w=(4-\sqrt{s})/(4+\sqrt{s})$. The expansion of $\log(1-2w\cos\theta+w^2)$ has cosine coefficients $-2w^n/n$. Set $\cos\theta=(16+s-2x)/(16-s)$ to obtain $\log x$ up to a constant. Polynomials of degree below $D$ cancel in the paired trace because such walks cannot wind. Bounding each remaining cosine by one gives
$$|\Psi|\le96D^4 w^D/(D(1-w)).$$
In (1) choose $r=\lfloor D^{1/5}\rfloor$, $a=1/(16HK)$. The displayed floor is at least $c_0 D^{-2/5}$ for a fixed $c_0>0$. Both the exceptional probability and the good-spectrum bound decay as in (3), since $w^D\le e^{-D\sqrt{s}/2}$.

**CHECKED · very small spectra.** For any fixed $h>0$, (2) with fixed $m>h$ gives $\mathbb E\max(1,D^{-4}/\lambda)^h=O(1)$ by integrating at $s=yD^{-4}$, $0<y<1$, choosing $m$ also large enough that $D^4(HK C_mD^{-4})^m=O(1)$. To use this for (3) it suffices to show
$$|\Psi|\le C(1+\log^2 D+\log_+(D^{-4}/\lambda)). \tag{4}$$
Then Cauchy bounds the expectation on the exceptional event by its square-root probability times $\exp(O_q(1+\log^2 D))$.

For (4) integrate half the paired heat trace against $dt/t$ using the scalar log integral. The constant traces cancel. The expansion of $e^{-tA}$ is an average of orthogonal transports over a nearest-neighbor walk with Poisson mean $8t$. For $0<t<1$ the paired trace costs at most $48D^4(8t)^D/D!$ since a discrepancy requires at least $D$ steps. From $1$ to $t_0=D^2/(128\log D)$, for sufficiently large $D$, a discrepancy requires coordinate displacement at least $D$. Its probability is at most $8\exp(-hD+2t(\cosh h-1))\le8D^{-9}$ by $h=12\log D/D\le1$. Multiply by $48D^4$.

For later times each diagonal heat block has norm at most the scalar return probability
$$L^{-4}\sum_{k\in(\mathbb Z/L)^4}\exp(-4t\sum_i\sin^2(\pi k_i/L))\le (L^{-1}+\sqrt{\pi}/(4\sqrt t))^4\le 8(L^{-4}+t^{-2}).$$
Use the linear lower bound on sine up to $\pi/2$ and the Gaussian integral. Integrating the two trace bounds from $t_0$ to $D^2$ costs $O(1+\log^2 D)$. Beyond $D^2$, split the heat time in half, bounding the trace at $t/2$ by a constant and gaining $e^{-t\lambda/2}$ from the other half. This adds $O(1+\log_+(1/(D^2\lambda)))$, proving (4).

**CHECKED · finite budget.** For the stated finite bound take $s=1/D$, $m=32$, $C_m=8200<2^{27/2}$. On good spectra the cosine bound is at most $288D^{7/2}e^{-\sqrt D/2}<1/400$ (decreasing in this range). By (2) the probability below $ys$ is at most $D^{-12}y^{32}$ for $0<y\le1$. Use $|\Psi|\le48D^4\log(16/\lambda)$ by counting the eigenvalues after dividing by 16. The bad contribution is at most $48D^{-8}(\log(16D)+1/32)<1/400$.

**CHECKED · retained general-group variant.** For a compact connected group and continuous orthogonal transport on $\mathbb R^p$ with no nonzero invariant vector, let the actual conditional link density be bounded by $B$ relative to Haar. For $p<l\le D$, $B_l=l(2l+2)^2$, one has
$$\Pr(\lambda_*<s)\le D^4\,5^p(6B)^l (B_l s)^{(l-p)/2},\qquad 0<s\le 1/B_l.$$
For a unit vector its Haar orbit has mean zero. Connectedness and the mean squared displacement two yield orbit points at distances $0,3d,6d,\ldots\le1$. Disjoint balls of radius $d$ about these points have equal orbit mass, giving a cap cost $\le3d$. At each base go $j$ steps in direction one, traverse a square in plane 23 and return, $0\le j<l$. Each loop has its own private square edge. If the minimum total squared displacement is below $a\le1$, one point of a $\sqrt a/2$-net of size $\le(5/\sqrt a)^p$ moves at most $2\sqrt a$ on every loop. Condition out the private edges. Otherwise telescoping the loops over every origin costs $B_l E$. Set $a=B_l s$.

For action $\beta\,\Re\mathrm{Tr}\,R(U_p)/d$ in the exponent with $R$ a fixed continuous $d$-dimensional unitary representation, one may take $B=e(1+2(1+6\beta))^{2d^2}$. Pack the image with normalized Hilbert–Schmidt balls of radius $1/(1+6\beta)$, using disjoint half-radius balls in dimension $2d^2$. The translated covering balls have equal Haar mass and the single-link log density varies from its maximum by at most one on the ball there. Thus for $\beta=O(\log D)$ the exponential excess in (3) is $O_{q,M}(D^{-M})$ for every fixed $M$. Indeed use $l=\lfloor D^{1/4}\rfloor$, $s=D^{-1}$ for the exceptional event and fixed large $l$ at $s=yD^{-4}$ for inverse moments. The heat and cosine estimates change only by the factor $p/3$. This version includes adjoint transport for compact connected simple groups with nonabelian simple Lie algebra.

## Limits

CHECKED. U(1) adjoint transport fixes the fiber and the floor vanishes. Flat SU(2) backgrounds can also have a zero mode. The bounds concern their probability, with every cover using one common field. A charged U(1) representation without invariant vectors can pass the general-group test. None of these operators is the physical transfer operator.

CHECKED countertest. At the background with just one link equal to $-I$, vary that link to $-\mathrm{diag}(e^{it},e^{-it})$. The six affected plaquettes contribute $6\beta(1+\cos t)$ to the Wilson action. Its second derivative at zero is $-6\beta$. This rules out uniform domination of a positive kinetic form by the bare Hessian at all backgrounds.

## Tried on

- Yang–Mills (2026-12-28) · CHECKED for the auxiliary determinant on repeated Wilson data. ARGUED · open for the pressure. Test an actual integration step for the same local quadratic form and measure on both periods. A different background law, an unconstrained scalar sector or the negative direction above breaks that inference.
- Random magnetic operators (2026-12-28) · ARGUED · untested for sharp spectral tails. Test whether favorable boxes of diameter of order $s^{-1/2}$ give a matching lower bound. This would require a lower probability estimate.
