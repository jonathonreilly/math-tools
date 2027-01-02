# What the Gaussian observation measures on a Wilson rectangle

**CHECKED by hand · finite volume.** The useful comparison is between two conditional laws with the same bulk contribution. Direct comparison with the bare Gaussian has a cost of order at least $\beta$ per spatial link. The difference-of-covariances estimate below avoids paying that cost explicitly. **ARGUED · open.** I have no small uniform bound on the remaining integral for Wilson theory.

This is a new application of the [damped affinity bound](../../../tools/damped-affinity.md). The motivation is the [Gaussian-channel paper](https://hexagonmath.org/2612.09512v1) §§6–7. The half step and shared-observation calculation build on LIBRARY entries `gaussian-half-step.md` and `heat-score-purity.md`. The paper does not assert any gauge result.

## 1. A row law valid at both parities

Use a periodic four-dimensional rectangular lattice with lengths at least 3, one direction of length $D$ to be doubled, Haar probability and factors $\exp(\beta(\operatorname{Re}\operatorname{tr}U_p/2-1))$ for $\beta\ge0$. Identify SU(2) with unit quaternions, inner product $\operatorname{Re}\operatorname{tr}(u^*v)/2$. Choose one orientation for each of $N$ spatial links. Denote product slice Haar measure by $da$, the square root of the spatial plaquette weight by $M(a)$ and standard Gaussian measure on $\mathbb R^{4N}$ by $\gamma$. Let $h$ be independent Haar vertex gauges, acting by $(ha)_{ij}=h_i a_{ij} h_j^{-1}$. Define
$$B(a,z)=M(a)\int e^{\sqrt\beta z\cdot(ha)-\beta N}\,dh,\qquad T=BB^*.$$
CHECKED. Integrating against $\gamma$ uses $|ha|^2=N$ and gives $e^{\beta((ha)\cdot(h'b)-N)}$ inside the two gauge averages. The relative vertex variables $h_i^{-1}h'_i$ are independent Haar and precisely supply the temporal links of a Wilson layer. The two $M$ factors split the spatial terms. Thus $Z_D=\operatorname{Tr}T^D$. The half step is Hilbert–Schmidt by the same calculation.

Choose the **second** endpoint always Gaussian. With the first endpoint denoted by $x$, use the unnormalized amplitude $K$ and its first reference law $\nu$ given by

| Period | $K$ | $\nu$ |
|---|---|---|
| $D=2k+1$ | $T^k B$ | slice Haar |
| $D=2k$ | $B^*T^{k-1} B$ | Gaussian |

CHECKED. Cyclicity or the singular values of $B$ give $\|K\|_{\rm HS}^2=Z_D$ and $\operatorname{Tr}[(KK^*)^2]=Z_{2D}$. More explicitly, $KK^*=T^D$ for odd $D$ and $KK^*=(B^*B)^D$ for even $D$. Other periods and the coupling are unchanged. Put
$$c_x=\int K(x,z)^2d\gamma(z),\qquad m(dx)=c_x\,d\nu(x)/Z_D,\qquad
p_x(dz)=K(x,z)^2d\gamma(z)/c_x.$$
Positivity gives $\sqrt{dp_x/d\gamma}=K(x,\cdot)/\sqrt{c_x}$. In the averaged squared row affinity the two $c$ factors cancel. Exactly
$$R=\mathbb E_{x,x'\sim m}\left(\int\sqrt{(dp_x/d\gamma)(dp_{x'}/d\gamma)}\,d\gamma\right)^2=\frac{Z_{2D}}{Z_D^2},$$
with independent starting points. In particular $0<R\le1$. The bottom of the spectrum alone would not control this ratio.

Write $K=PB$ using the table. For fixed $x$, normalize $P(x,a)M(a)\,da\,dh$ to a probability and let $\rho_x$ be its image under $U=ha$. Each link has unit length. Start two independent draws $U,V$ from $\rho_x$ and then **tilt their joint law** by $e^{\beta U\cdot V}$ with normalizer $D_x=\mathbb E_{\rho_x^{\otimes2}}e^{\beta U\cdot V}$. Let $\pi_x$ be the resulting law of $S=\sqrt\beta(U+V)$. Then
$$\frac{dp_x}{d\gamma}(z)=
 \frac{\left(\int e^{\sqrt\beta z\cdot U}\,d\rho_x\right)^2}{e^{\beta N} D_x}
 =\int e^{z\cdot S-|S|^2/2}\,d\pi_x(S).$$
CHECKED by expanding $|S|^2=2\beta(N+U\cdot V)$. Thus $p_x$ is exactly the law of $S+G$ for fresh independent Gaussian $G$. The tilt is present even before the observation. For the covariance integrand at time $t$ in the tool, use the pair law relative to $\rho_x^{\otimes2}$ proportional to
$$\exp\left(\sqrt\beta\,y\cdot(U+V)+(1-t)\beta\,U\cdot V\right).$$
At $t=1$ these draws separate. At $t=0$ the common vertex gauges preserve the tilt. A vertex center flip negates any incident link and hence $\mathbb E_{\pi_x}S=0$ for **each** $x$. No bipartite-period assumption is needed.

## 2. Two ways the test can fail

**CHECKED · the absolute divergence is too large.** Jensen gives $D_x\ge1$ because $\mathbb E_{\rho_x^{\otimes2}} U\cdot V=|\mathbb E_{\rho_x}U|^2\ge0$. The density formula gives
$$D_{\rm KL}(\gamma\Vert p_x)\ge2\beta N-2\sqrt{\beta N}\,\mathbb E_\gamma |G|\ge (2\beta-4\sqrt\beta)N.$$
Conversely $\partial_\beta\log\mathbb E_{\rho_x^{\otimes2}}\exp(\beta U\cdot V)\ge0$ by convexity, **holding $\rho_x$ fixed** in that derivative. Hence $\mathbb E_{p_x}|z|^2\ge4N+2\beta N$. The entropy variational bound with $f(z)=|z|^2/4$ gives
$$D_{\rm KL}(p_x\Vert\gamma)\ge (1+\beta/2-2\log 2)N.$$
The same bounds hold after mixing the rows. For the reverse direction use the common pointwise density upper bound before taking logs. For the forward direction mix the moment bounds. This rules out a small bare-noise divergence in either direction even if **all** rows coincide. In that case $R=1$ and the centered budget is exactly zero.

**CHECKED · losing the sign in the covariance evolution can waste a power of scale.** In the [scalar Gaussian test](../../../tools/damped-affinity.md) with prior variance ratio $21/20$ the undamped sufficient cost is unbounded as the common scale grows. The discounted cost is at most $1/800$. No Wilson estimate follows from this example.

## 3. A falsifiable remaining estimate

**CHECKED · sufficient budget.** For each rectangle take $x,x'$ independently from the actual $m$. With the pair tilt above, compute the two posterior covariances and means at the same $y\sim N(0,tI)$. Use $B(x,x')$ from the [bound](../../../tools/damped-affinity.md), distinct from the half-step kernel. For example try $\lambda(t)=2b/(1+bt)$ with $b=\beta$, which gives $w(t)=(1-t)(1+bt)/(1+b)$. Keep the positive penalty whenever the covariance sum is small along the mean difference. If
$$\mathbb E_{x,x'} B(x,x')\le4/1501,$$
then $R\ge1500/1501$ and $-\log R\le1/1500$. Double the four axes in order at the same coupling, denoting successive partition functions by $Z_0,\ldots,Z_4$. The exact telescope is
$$16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}\left[-\log(Z_{j+1}/Z_j^2)\right].$$
Thus the common allocation suffices for $1/100$. More generally any nonnegative upper bounds $b_j<4$ on the four expected costs with $\sum_j 2^{3-j} b_j/(4-b_j)\le1/100$ suffice.

**CHECKED · first diagnostic.** At $t=0$, distinct link blocks of each covariance vanish by a center flip at a vertex incident to just one of them. The spatial graph is simple. On one link the marginal is rotation invariant by left and right multiplication. Put $r_e(x)=1+\mathbb E_{\rm tilted}[U_e\cdot V_e]$. The covariance block is $\beta r_e(x) I_4/2$. Therefore
$$\mathbb E_{x,x'}\|C_x(0)-C_{x'}(0)\|_F^2=2\beta^2\sum_e\operatorname{Var}_m r_e.$$
This is a cheap way to locate a dangerous contribution. One instant has zero integration measure. A rejection of the budget needs a lower bound integrated over a time interval. Keep only diagonal blocks in the nonnegative Frobenius term with the actual factors $wFA$. Exceeding $4/1501$ on even one such subinterval refutes this allocation for that rectangle and damping choice. Passing the check leaves off-diagonal correlations and the positive penalty.

**ARGUED · priority.** First look for cancellation in the radial response and then in long-range covariance differences. The half step, zero mean and this observation inequality work for U(1) too, with two real coordinates per link. To be selective the upper bound must use dynamics distinguishing the groups. No such inequality or control uniform in cutoff is established. For S1a it would need to hold on a single construction's cofinal periods at arbitrarily fine good meshes with a common physical size bound. For S1b the seed uses a fixed family and infinitely many cutoffs. Neither would supply all the remaining Clay construction obligations.

**CHECKED · scope of verification.** The Gaussian integrations, differentiation and lattice identification here are hand derivations. [Affinity.lean](../../../work/2026-12-27/b07/Affinity.lean) checks coordinate drift cancellation, the scalar Gaussian numerator, the ratio threshold and the final weighted arithmetic. No kernel certification of the analytic bound, physical input or gap is claimed.
