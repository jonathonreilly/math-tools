# What a separator can buy on a periodic box

**ARGUED · local derivation, 2026-12-26.** The [passage-time paper](https://hexagonmath.org/2612.07822v1) uses free separating paths and conditions on the last one in §8. It proves none of the Wilson claims here. Can an exact separation with a random flag replace a full estimate of a periodic partition function? The first test below is sufficient. Both versions that demand separation at one microscopic step before averaging temporal links fail on the actual Wilson measure. The [follow-up test](../../../work/2026-12-25/b20/projected-seam.md) treats the minimum after Haar integration at sufficiently large coupling parameter. This is a restriction on the method. There is no estimate here of the Wilson mass gap.

## 1. One loop

Fix the bare coupling throughout each comparison. Let $Z_j$ be the periodic partition function with the first $j$ axes doubled from $D$ to $2D$, using the same local Haar and action normalizations. Let $h_j=\log(Z_j^2/Z_{j+1})$. Then

$$16\log Z_0-\log Z_4=8h_0+4h_1+2h_2+h_3.$$

Work along the next axis. For a bounded strictly positive symmetric measurable kernel $K$ on a probability space with positive semidefinite integral operator, let $Z(n)=\operatorname{Tr}K^n$, $n\ge2$ even. Products of two Hilbert–Schmidt operators have a trace and the cyclic integrals here compute it. Write $p_i=\lambda_i^n/Z(n)$ in decreasing order, with multiplicities. The defect is $h=-\log\sum_i p_i^2$. Thus

$$-\log p_1\le h\le -2\log p_1.$$

For nonzero $\lambda_1$, the relative excitation sum $\sum_{i>1}(\lambda_i/\lambda_1)^n$ equals $1/p_1-1$. This retains the number of excitations. A first eigenvalue ratio alone misses that factor.

Suppose $0\le R(x,y)=u(x)u(y)\le K(x,y)$ almost everywhere with $u\ge0$ in $L^2$. Under the normalized cyclic product of $K$, flag each edge independently given the loop with probability $R/K$. Write $H=K-R$. The probability of no flags is

$$f=\operatorname{Tr}(H^n)/Z(n).$$

**CHECKED · hand argument.** The $(i+1)$st singular value of $K$ is at most the $i$th of $H$. Restrict the input perpendicular to $u$ and to the first $i-1$ right singular vectors of $H$. The operators agree there and the codimension is at most $i$. Thus $1-p_1\le f$ by summing powers, since $H$ is self-adjoint and $n$ is even. Entrywise domination need not imply operator order. For $f<1$,

$$0\le h\le-2\log(1-f)\le 2f/(1-f).$$

Hence $f\le1/3001$ on each rectangle suffices for the requested $1/100$. For repeated equal slabs take $K$ to be the already composed transfer and $n$ their count. Replacing the same rank-one part on every slab is essential to this proof. A rank-$k$ approximation directly controls the tail beyond $k$, which would allow several large states.

## 2. A check on the converse

**CHECKED · hand example and exact rational constants.** With counting measure take $m=128$ independent bits and $K=L^{\otimes m}$ for $L=\frac15\left(\begin{smallmatrix}4&1\\1&4\end{smallmatrix}\right)$. Multiplying the kernel by $2^m$ switches to uniform probability measure with identical cyclic weights. Take $n=32$ and $r=3/5$. Then $Z(n)=(1+r^n)^m$ and $15h\le15\cdot256r^{32}<1/100$.

For **any** dominated nonnegative one-step outer product $R$, set $W=5^m R$ and $M=\left(\begin{smallmatrix}2&1\\1&2\end{smallmatrix}\right)^{\otimes m}$. Then $W_{xy}\le M_{xy}^2$ entrywise. For $i=(x,y),j=(s,t)$ take $b_{ij}=M_{xt}M_{sy}$. Rank one gives $W_iW_j=W_{xt}W_{sy}\le b_{ij}^2$. Both sums along rows and columns of $b$ are $9^m$. Summing $2W_iW_j\le b_{ij}(W_i+W_j)$ gives $\sum R_{xy}\le(9/5)^m$. Independently, the entrywise square root of $R$ is an outer product. Its squared operator norm is its squared Frobenius norm and is at most the squared operator norm of $5^{-m/2} M$ by entrywise positivity. This gives the same bound.

A return entry of $K^{31}$ is at most $[(1+r^{31})/2]^m$ by the two eigenvectors of $L$. A union bound on flags, with $Z(32)\ge1$, now gives

$$1-f\le 32\big[(9/10)(1+r^{31})\big]^{128}<32(91/100)^{128}<1/1000.$$

This failure occurs with a small defect even for the best choice of one microscopic outer product. It suggests blocking before attempting to erase the boundary.

## 3. Conditional sign pairs in the Wilson law

**ARGUED · uniform hand estimate.** Consider the ordinary periodic four-dimensional $SU(2)$ Wilson law with spatial periods $L_1,L_2,L_3\ge3$, time period $n\ge3$ and $\beta\ge1$. Each oriented positive link has reference Haar probability, opposite links are inverses and each unoriented plaquette contributes $\exp[\beta(\tfrac12\operatorname{ReTr}U_p-1)]$ once. This section does not require even time.

Denote spatial configurations on the two sides of a seam by $X,Y$ and temporal links across it by $g$. Take $K_g(X,Y)$ to contain the temporal plaquettes between the slices and half of each slice's spatial action. In time gauge $K_g(X,Y)=K_0(X,gY)$ where $0$ denotes identity links and $(gY)_{vi}=g_vY_{vi}g_{v+i}^{-1}$. The transfer is $T=\int K_g\,dg$. To see positivity directly, identify unit quaternions with $S^3$ and use $\tfrac12\operatorname{ReTr}(xy^*)=x\cdot y$. The series for $e^{\beta x\cdot y}$ is a nonnegative sum of Gram kernels of tensor powers. Products and multiplication by identical spatial weights at both ends preserve positivity. $K_0$ commutes with simultaneous spatial gauge transformations, hence $T=K_0 P=P K_0 P$ for the orthogonal Haar projection $P$.

On both slices select positive links in direction 1 with arbitrary first coordinate and, on each transverse cycle of length $L$, positions $0,2,\ldots,2(\lfloor L/2\rfloor-1)$. This gives

$$m=L_1\lfloor L_2/2\rfloor\lfloor L_3/2\rfloor$$

pairs. Condition on all other links including $g$. No spatial plaquette includes two selected links. No other temporal plaquette joins two selected links because $n\ge3$. Thus the pairs are independent. For each write $x$ for the first link and $y$ for its transported partner. Their density with respect to the two Haar measures is proportional to

$$\exp\{\beta(x\cdot y+a\cdot x+b\cdot y)\},\qquad |a|,|b|\le5.$$

Each of the five other plaquettes at a link contributes a linear functional of norm one, by orthogonality of quaternion multiplications and inversion.

Choose a unit $e$ perpendicular to $a,b$ for this pair using only the exterior, for instance normalize the first nonzero standard basis projection onto the orthogonal complement. Set $\sigma=\operatorname{sgn}(x\cdot e)$, $\tau=\operatorname{sgn}(y\cdot e)$. Simultaneous reflection makes both marginal signs fair. Given the projections onto $e^\perp$ and both absolute coordinates, the mean of their product is $\tanh(\beta |x\cdot e|\,|y\cdot e|)$.

Put $s=1/(10\sqrt\beta)$. Conditional on $y$, the tilt of $x$ is $h=\beta(a+y)$ of norm at most $6\beta$. The folded density at $t=|x\cdot e|$ is proportional to

$$d(t)=\sqrt{1-t^2}\cosh(h_e t)\int_{S^2}\exp(\sqrt{1-t^2}\,h_\perp\cdot z)\,d\sigma_2(z).$$

For $0\le t\le s\le t'\le3s$ the prefactor ratio is at least $0.95$. The decrease in the square root is at most $9s^2/(1+0.95)\le5s^2$. Hence the integral ratio is at least $e^{-30\beta s^2}\ge0.7$ and the hyperbolic cosine increases. Thus $d(t')\ge d(t)/2$. The outer interval has twice the length of the inner one. The conditional probability of magnitude at least $s$ is at least $1/2$, also with the links reversed. Conditioning once and using the other marginal gives joint probability at least $1/4$. Consequently

$$c=\mathbb E(\sigma\tau\mid\text{exterior})\ge \tfrac14\tanh(1/100)\ge1/404>1/500.$$

The estimate stays positive at weak coupling because the band shrinks on the fluctuation scale. A fixed-width lower density comparison would lose that feature.

## 4. From signs to a limit on common mass

**CHECKED · hand argument with a finite algebra check.** Define $\operatorname{Aff}(P,Q)=\int\sqrt{dP\,dQ}$ using any common dominating measure. Collapsing each sign fiber by Cauchy–Schwarz can only increase affinity. The conditional law of the sign strings is the product over pairs of $(1+c_i\sigma_i\tau_i)/4$. For any competing law which is a product **between** the two strings, its square root is an outer product of unit vectors. Dependence within each string is unrestricted. Affinity is at most the operator norm of the matrix of entrywise square roots of the sign law. It is a tensor product with factors

$$\frac12\begin{pmatrix}\sqrt{1+c_i}&\sqrt{1-c_i}\\ \sqrt{1-c_i}&\sqrt{1+c_i}\end{pmatrix}.$$

Each norm equals its row sum. The square of this sum is $(1+\sqrt{1-c_i^2})/2\le1-c_i^2/4$. For a rational bound use $\sqrt u/2\le(u+q^2)/(4q)$ at $q=1\pm1/1000$ respectively. The two upper bounds sum to $1-(1000c_i-1)/1999998$. Thus with $\rho=1-1/1999998$ the affinity is at most $\rho^m$ and $\rho^2<1-10^{-6}$. This applies also to the full conditional law against any product across the two selected link sets. The choice of axes may depend on the shared exterior.

For an accepted subprobability of conditional mass $p>0$ with normalized law $Q$ and $pQ\le P$, affinity is at least $\sqrt p$ by integration against $Q$. Thus any such product component has mass at most $\rho^{2m}$. For normalized joint laws with possibly different exterior marginals, a uniform conditional affinity bound also holds unconditionally by integrating it against the geometric mean of those marginals, whose integral is at most one.

## 5. Two consequences before temporal integration

**ARGUED · one loop.** Assume a flag at the seam comes from replacing $K_g(X,Y)$ by $0\le R_g(X,Y)=v_g(X)w_g(Y)\le K_g(X,Y)$ for each fixed $g$, with nonnegative factors. Given the exterior of §3, the other weights split between the two chosen sets. The accepted conditional subprobability therefore has exactly the product form of §4. The mean chance of this flag is at most $\rho^{2m}$. The chance of any such flag in $n$ steps is at most $n\rho^{2m}$. For a dominated sum of $k$ such nonnegative terms the same union bound costs an extra factor $k$.

This includes a useful attempt to implement §1. Given $u(X)u(Y)\le K_0(X,Y)$, first average $u(kX)u(kgY)$ over a Haar gauge transformation $k$. Every integrand is dominated by $K_g$ by simultaneous invariance. Averaging also over $g$ produces $(Pu)(X)(Pu)(Y)$ by Haar invariance. Linearity of the single-flag expectation preserves the bound. This calculation says nothing about a minorant found only after integrating $g$.

**ARGUED · two loops.** For the [exchange criterion](../../../tools/slab-switch-product.md), take two independent ordinary Wilson loops of length $n$ and retain both temporal link fields. At one seam let

$$A=K_g(X,Y)K_{g'}(X',Y'),\qquad B=K_g(X,Y')K_{g'}(X',Y).$$

The largest common part invariant under exchanging the two outgoing slices with the temporal links held fixed is $\min(A,B)$. Let $P_2$ be the original pair law and $Q_2$ the normalized law with that one seam crossed, replacing $A$ by $B$. Integrating the temporal links and following the joined loop gives normalizing constants $Z(n)^2$ and $Z(2n)$ respectively, now with $K=T$. Hence

$$\mathbb E_{P_2}\min(1,B/A)\le\mathbb E_{P_2}\sqrt{B/A}
=\sqrt{Z(2n)/Z(n)^2}\operatorname{Aff}(P_2,Q_2)\le\rho^m.$$

Indeed positivity of $T$ bounds the trace ratio by one. Condition on everything except the selected pairs in the **first** loop. In the crossed law their two slices now interact only with fixed exterior links, so the conditional law splits. In the ordinary law §3 holds. Apply §4 before integrating the exterior.

The integrated common kernel $C=\int\min(A,B)\,dg\,dg'$ is admissible for the two-copy transfer $T\otimes T$. Its mean accepted fraction equals the leftmost expectation by disintegration. For any smaller common parts the right side of the exchange bound is at least $1-n\rho^m$ by $1-\prod(1-c_i)\le\sum c_i$. On bounded-aspect growing boxes both one-step tests become useless uniformly for $\beta\ge1$. An upper bound close to one on a defect does **not** say that the defect is large.

**Limits.** Integrating a minimum can discard far more than taking the minimum of integrals. The argument fixes both temporal fields at the crossed seam. It does not apply to arbitrary couplings of them, to the largest common part formed from $T$ itself, or to thick slabs. The [separate radial proof](projected-seam.md) addresses the largest one-step common part. It gives no positive distinction from a Coulomb phase. The sign reflection uses a spare transverse direction on $S^3$ and need not exist for two given fields on $S^1$. A successful positive estimate would still have to distinguish weak four-dimensional $U(1)$ and survive removal of the cutoff.

## 6. Scope and checks

- **CITED** The team's LANE record, library/cmtev-skeleton-r1.md §§0–1, separates the pressure, phase and continuum field requirements. The [Clay formulation](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf), pp. 5–6 and 12, also requires construction of a nontrivial theory. The finite cyclic calculation alone does not establish that. It may be useful separately for testing a particular sufficient condition.
- **CITED** Compare LANE library/gap-m1r-astra62.md, the sections on information at arbitrary separation and distinguishing long slices from products. Those arguments study fixed coupling and elongated cuts. Here the fixed exterior includes temporal links, the separation is one step, and the sign estimate is uniform for $\beta\ge1$. The sign calculation on its own does not settle the comparison after marginalizing those links.
- **CHECKED** Lean 4.37.1 with Std, one thread, [source](../../../work/2026-12-25/b20/PeriodicCuts.lean), final kernel log. The declarations `mass`, `crossed` handle finite rational weights and the crossed bound in §2. `threshold`, `telescoping`, `exampleNumbers` check the rational arithmetic. `aff` proves twice the tensor bilinear form is bounded by the product of the row sums times the sum of the two squared norms, for arbitrary finite depth and nonnegative rational entries of the indicated symmetric form. `tangentGap`, `rowIdentity`, `signRow`, `signConstants` check the algebra and constants in §§3–4. Only standard axioms appear. The real finite inequalities follow by continuity or the direct arguments above.
- **ARGUED** The integral, spectral, geometric and physical arguments are hand derivations. No Lean theorem here is a Wilson inequality, a continuum theorem, or a formalization of a paper. The first remaining test is whether an actual **composed and projected** slab of fixed physical width admits a useful common part on the ordinary pair of loops. Compare the exact swapped and unswapped boundary likelihoods before introducing any pointwise estimate on microscopic fields.

## 7. A partial converse after changing the time length

**ARGUED.** Let $T$ be a bounded symmetric strictly positive kernel with positive semidefinite operator. For even $d\ge2$ use $M=T^d/\operatorname{Tr}T^d$. This is a Gram kernel of rows $F_x$ of $T^{d/2}/\sqrt{\operatorname{Tr}T^d}$. Choose a top unit eigenvector $e\ge0$ of $T$ (replace a maximizer of the Rayleigh quotient by its absolute value). Write $a_x=\langle F_x,e\rangle$, $s_x^2=\|F_x\|^2-a_x^2$. Then $\lambda=\int a^2=\lambda_{\max}(M)$ and $\delta=1-\lambda=\int s^2$. When $\delta\le1/2$, take $u_x=\sqrt{(a_x^2-s_x^2)_+}$. The [Gram calculation](../../../tools/gram-product-floor.md) gives $u_xu_y\le M(x,y)$ and squared Hilbert–Schmidt residual at most $2\lambda\delta$. To check the orthogonality there, the unprojected second moment operator of the rows is $M$ and $Me=\lambda e$.

Put $h_d=\log(Z_d^2/Z_{2d})$. By §1, $\lambda\ge e^{-h_d}$. Hence if $h_d\le\log 2$, on an even number $k\ge2$ of these **already composed** steps there is a rank-one flag satisfying
$$f_{kd}\le(2\delta/\lambda)^{k/2}\le[2(e^{h_d}-1)]^{k/2}.$$
This statement costs a factor $k$ in time, leaving the spatial periods unchanged. For §2 at $d=32$ the exact value of $2\delta/\lambda$ is $2((1+(3/5)^{32})^{128}-1)<1/3001$. Thus already $k=2$ works for this example. It would be circular to assume the short Wilson estimate in order to prove it by this converse.

**CHECKED.** The rational squared difference, pointwise sign cases, residual budget and numerical comparison are checked in [BlockReset.lean](BlockReset.lean) with kernel log. The operator and spectral steps are hand arguments.
