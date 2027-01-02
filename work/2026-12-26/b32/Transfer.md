# A balanced-block test and a center-twist obstruction

**CHECKED · Scope.** This is a finite-volume deduction from [exact grouping](../../../tools/exact-grouping.md), a lemma of [row 25, §3, p. 4](https://github.com/fabricefoy/math/blob/d65daca5e8b490c75e4e24b9f5977c1b62060774/preprints/depth-stability/depth-stability.pdf#page=4). The Wilson analysis below is my own. The estimates are hand arguments. [Checks.lean](../../../work/2026-12-26/b32/Checks.lean) only handles the specified integer implications. **ARGUED · Open.** No uniform overlap estimate at the physical scale is established here.

## One axis at a time

**CHECKED.** Let $Z_i$ denote the periodic partition function with the first $i$ sides doubled from $D$ to $2D$ at the same $\beta$. Then
$$
16\log Z_0-\log Z_4
=\sum_{i=0}^3 2^{3-i}(2\log Z_i-\log Z_{i+1}).
$$
Take the next axis as time. Its transverse sides $L_1,L_2,L_3$ lie in $\{D,2D\}$. For the worked example take even $D\ge4$. Use normalized Haar measure and Wilson action $S=\sum_p(1-\tfrac12\operatorname{ReTr}U_p)$. Define the one-step kernel $T$ on spatial link configurations by integrating $\exp(-\beta S_{\rm step})$ over the temporal links, counting the spatial plaquettes on each end with weight one half and intervening temporal plaquettes with weight one. Time reflection gives a symmetric continuous kernel. Composition integrates the intermediate slices.

Set $A=T^{D/2},\ F=A^*A=T^D$. These are Hilbert–Schmidt and trace class respectively by compactness and composition. Closing the slab gives $Z_i=\operatorname{Tr}F$, $Z_{i+1}=\operatorname{Tr}F^2$. For an end slice $x$, let $P_x$ project onto the normalized column $A(\cdot,x)/\sqrt{F(x,x)}$. The denominators are positive. The actual single-slice marginal on the periodic rectangle and the overlap are
$$
d\mu(x)=F(x,x)\,dx/Z_i,\qquad
\sigma=\int P_x\,d\mu(x)=F/Z_i,\qquad
k(x,y)=\operatorname{Tr}(P_xP_y)=\frac{F(x,y)^2}{F(x,x)F(y,y)}.
$$
The cost in that direction is $-\log(1-L)$ with $L=1-\operatorname{Tr}\sigma^2$. The shell test of [row 18](../../../tools/coupon-spectrum.md) uses $\rho=F^2/Z_{i+1}$ instead. The two normalizations give the same cost because $\operatorname{Tr}\sqrt\rho=Z_i/\sqrt{Z_{i+1}}$.

## What has to be bounded

**CHECKED.** Take any measurable control $h(x)$ in a separable real Hilbert space with mean zero and norm at most one. Let $g$ be a real integrable function of mean at most zero. All means here are under $\mu$. Put $N=3004$. If every block $(x_1,\ldots,x_N)$ from a common full-measure set satisfies
$$
 \left\|\frac1N\sum_j h(x_j)\right\|\le \frac1{27}
 \quad\Longrightarrow\quad
 \frac1{N^2}\sum_{j,l}(1-k(x_j,x_l))\le \frac1{3002}+\frac1N\sum_j g(x_j),
 \tag{1}
$$
then $L\le 1/1501$. Repetitions are allowed. An almost-everywhere statement for independent tuples would not in itself cover these repetitions.

To see this for continuous labels, approximate the integrable vector $(P_x,h(x),g(x))$ in first mean by finite laws on actual labels in that set. For example, truncate a small integrable tail, cover the rest up to small measure by finitely many small balls in the separable range and select one realized value per cell. Use a fixed realized value on the discarded tail. The approximating means converge in Hilbert–Schmidt, control and scalar norm. Apply the finite grouping lemma to $(P,h)$ with $R^2=2$. The control means tend to zero, so $8/6007<1/27^2$ ensures all used blocks eventually qualify. For each approximant the variance of the projector is precisely its impurity, and the control variance is at most one. Average (1), apply the variance budget in the card, and pass to the limit to obtain
$$
 L\le 1/3002+(L+1)/3004,\qquad L\le1/1501.
$$
Four such bounds give $15\log(1501/1500)\le1/100$. Neither a finite sampling run nor a few measured plaquettes verify (1).

## Paying explicitly for an exceptional set

**CHECKED · Uniform in the cutoff.** Fix $m\ge4$ pairwise edge-disjoint spatial plaquettes on the slice. For instance use one $(1,2)$ plaquette in each of $m\le L_3$ layers. Put $s=(1+\beta)^{-1/2}$, $\beta\ge0$. Let $E$ require all $m$ holonomies to have angle at most $s/8$ from the identity, where $\cos\theta(U)=\tfrac12\operatorname{ReTr}U$. Then
$$
 \mu(E)\le12^{-m}.
$$
Indeed condition in the full periodic Wilson law on every link except one link of the first selected plaquette. Identify SU(2) with the unit quaternions. Each of the six incident plaquettes contributes a real linear form on that unit sphere with coefficient of norm one, since inversion is quaternion conjugation. The conditional density is therefore proportional to $\exp(\kappa\cos\theta)$ about some pole, $0\le\kappa\le6\beta$. The event on the plaquette cuts out a cap of radius $s/8$, possibly about a different pole. On the radius-$s$ cap about the density maximum the exponent is at least $\kappa-3$ by $1-\cos s\le s^2/2$. Haar cap mass is proportional to $\int_0^s\sin^2 r\,dr$, from spherical coordinates in three dimensions on the unit sphere in four-space. On $[0,1]$ use $5r/6\le\sin r\le r$. The conditional probability is at most
$$
 e^3\,\frac{36}{25\cdot8^3}<\frac1{12}
$$
using $e<3$. The other events are measurable without that link. Iterate the bound. No independence of the plaquettes is used.

Consequently $g(x)=2(1_E(x)-12^{-m})$ has nonpositive mean. The ordered pairs touching $E$ cost at most twice the empirical fraction of $E$. It is enough on each balanced block to bound the sum over pairs **both outside** $E$, divided by $N^2$, by $1/3002-2\cdot12^{-m}$. This is positive for $m\ge4$. This payment covers the indicated exceptional set only.

## A family that kills a stronger assertion

**CHECKED · Fixed lattice.** Multiply every direction-one link crossing a fixed spatial seam by $-I$ and denote this involution by $C$. Applying it at every time preserves action and Haar measure. Thus $\mu$ is invariant and a bounded odd control $h(Cx)=-h(x)$ is centered. With the charge just given, a block of $N/2$ copies each of $x,Cx$ outside $E$ is balanced. It forces
$$
 \tfrac12(1-k(x,Cx))\le1/3002-2\cdot12^{-m}.
$$
This fails for every fixed rectangle above and all sufficiently large $\beta$.

Start with an identity slice and rotate one direction-two link of the first tested plaquette through $s/4$. Call the result $x_\beta$. Both $x_\beta,Cx_\beta$ lie outside $E$. Every spatial line winding around direction one has holonomy $I$ at the first end and $-I$ at the second. At fixed transverse coordinates, transport each successive loop to the same base point with temporal links. The distance of two consecutive loop holonomies is at most the sum of the $L_1$ intervening plaquette angles. This follows by replacing one factor in the loop product at a time after transporting its two ends, and using bi-invariance. The sum of angles over the $D L_1$ plaquettes in that strip is at least $\pi$. Since $1-\cos\theta\ge2\theta^2/\pi^2$ on $[0,\pi]$, Cauchy–Schwarz gives cost at least $2/(DL_1)$ per strip. The strips are disjoint. Thus the off-diagonal action is at least $2L_2L_3/(DL_1)\ge1$, and $F(x_\beta,Cx_\beta)\le e^{-\beta}$.

For fixed sides, as $\beta$ increases the two equal endpoints of the diagonal slab tend to the identity slice. Continuity at the all-identity interior gives a fixed open neighborhood of positive Haar volume $v_D$ with diagonal action below $1/2$ for large $\beta$. So $F(x_\beta,x_\beta)\ge v_D e^{-\beta/2}$, and the twisted diagonal is equal by symmetry. It follows that $k(x_\beta,Cx_\beta)\le v_D^{-2}e^{-\beta}\to0$. Strict violation persists on an open set, and a common full-measure set meets it together with its twist.

**ARGUED · Decision.** Reject a proof of (1) with this charge and an odd control that asserts the same bound for all fixed $D$ at weak coupling. The volume $v_D$ can shrink rapidly. This calculation says nothing decisive along a growing physical sequence. On that sequence first test the twisted overlap against the displayed threshold before attempting the many-column inequality. A proof based merely on an abelian center twist would still lack a mechanism separating SU(2) from weak U(1).
