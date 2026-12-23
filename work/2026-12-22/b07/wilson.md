# A variance schedule for a conditional Wilson link

**ARGUED.** Of the transferred methods, try [exact conditional variance](../../../tools/variance-clock.md) first. The source is [Henriksson v2, Lemma 2](https://hexagonmath.org/2612.05808v2), pp. 3–5. The argument below checks a uniform local extension by hand. It is a way to expose a link in stages. It yields no pressure or mass estimate.

## The target to keep in view

**CITED.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require a nontrivial theory for each compact simple group, with local fields, the stated short-distance behavior and a positive finite spectral threshold. The same phase has to carry the fields and the gap. I see no inconsistency. The order of perturbative agreement needs to be made precise in a proposed construction.

**CITED.** In the supplied skeleton r1, §1 S1a/S10, choose the construction and refinement, then a fixed $r>0$. For cofinally many periods $P$ and at each of them arbitrarily fine good meshes $a$, the requested input is some integer $3\le D\le\min(r/a,P/a)$ with $\beta_{a,P}>0$ and
$$\Phi=16\log Z_\beta(D^4)-\log Z_\beta((2D)^4)\le 1/100.$$
Use the same coupling, Haar probability and untwisted plaquette action on both boxes. The proposed spectral implication needs the matching continuum and transfer hypotheses. The alternate S1b/S9 construction asks only for infinitely many passing cutoffs at one fixed side and has scalar scope. Neither implies the other from a common leading coupling slope. These are interfaces from the record, not replays.

**CHECKED.** An alternative spectral test in one reconstructed phase with nonnegative Hamiltonian $H$, vacuum $\Omega$ and nonempty positive spectrum is to bound $\langle v,e^{-tH}v\rangle\le q\|v\|^2$ at a single physical $t>0$ with common $0<q<1$ on a total linear subspace of $\Omega^\perp$. Continuity and the spectral theorem exclude spectrum on that subspace below $-\log(q)/t$ and exclude extra zero modes. Testing a nontotal family can miss an orthogonal massless summand. This is the record's S1f criterion, not progress on its hypothesis.

## Uniform local statement

**CHECKED by hand.** Fix $0<p<1$. In the four-dimensional SU(2) Wilson model condition on all links except one, on a periodic lattice of side at least three. There is a radial variable $Y$ for this link whose mean $m$ and standard deviation $s$ satisfy $|m|+s+s^{-1}\le C$ uniformly in the exterior and $\beta\ge0$. Its law is $(1-p)\rho+p\tau$, with both components having those same first two moments. On the $\rho$ branch one can reveal $Y$ in stages with
$$\operatorname{Var}(Y\mid\mathcal F_n)=s^2 4^{-n},\qquad
|Y-E(Y\mid\mathcal F_n)|\le C_p(n+1)^2 2^{-n}.$$
Here the filtration is on that branch. The same absolute bound holds for consecutive mean increments. On the $\tau$ branch all fixed moments are bounded uniformly in the exterior and cutoff, with constants depending on $p$ and the order. No uniform compact support for that branch is claimed.

### 1. Choice of coordinate

Identify SU(2) with the unit quaternions, hence Haar probability with uniform surface measure on the unit three-sphere. Reverse any plaquettes necessary so the link enters linearly. Each of its six staples contributes a scalar product with a unit four-vector, since half the real trace is the scalar quaternion part. Let $S$ be the sum of these six vectors. Relative to a polar axis along $S$ let $x$ be the scalar coordinate, using any axis when $S=0$. The conditional density is proportional to $e^{t x}\sqrt{1-x^2}$ for $-1<x<1$, where $t=\beta |S|$. The remaining angular direction is uniform on the two-sphere, independent of $x$. This follows by slicing surface area, or from $\sin^2\theta\,d\theta$ and $x=\cos\theta$.

Set $Y=(1+t)(1-x)$, $a=1+t$. Up to normalization its density on $[0,2a]$ is
$$g_a(y)=\sqrt{y(2-y/a)}\exp(-(1-1/a)y).$$
For $a\ge2$ it is bounded above by $\sqrt{2y}e^{-y/2}$. For $1\le a<2$ it is bounded by $\sqrt{2y}\,1_{[0,4]}$. On $[1/4,1]$ it is bounded below by $e^{-1}/2$ in both cases. Thus normalization is uniformly bounded above and away from zero. All fixed moments are bounded and uniformly integrable. The variance has a positive lower bound by two separated subintervals of the lower-density interval and the independent-copy variance formula. The raw second moment matrix for $v=(1,y,y^2)^t$ dominates a positive constant times $\int_{1/4}^1 vv^t\,dy$, a positive definite matrix.

### 2. A uniform repair of the tails

Write $\mu$ for this law. Choose $R>4$ large and first keep $\mu$ on $[0,R]$. On this fixed interval prune sparse dyadic cells as in the source, fine to coarse, removing cells with current mass below $\alpha|I|/(j+1)^2$ at depth $j$. The decreasing limit $\nu$ loses at most $\alpha R\sum_{j\ge0}(j+1)^{-2}$ in pruning. Each surviving cell has at least its test mass. Define
$$G=\int vv^t\,d\nu,\qquad b=(1-p)G^{-1}\int v\,d(\mu-\nu),\qquad w=1-p+b^tv.$$
The norm of the change in the raw matrix is bounded by the fourth-moment tail plus its lower-order tails and $O((1+R^4)\alpha R)$. The tails decay exponentially up to a polynomial, uniformly in $a$. Choose $R$ so that the tail contribution to $\|b\|(1+R+R^2)$ is arbitrarily small using the uniform inverse bound, then choose $\alpha>0$ small for that fixed $R$. In particular $|b^tv|\le\min(p,(1-p)/2)$ throughout $[0,R]$. So
$$\rho=w\nu/(1-p),\qquad \tau=(\mu-w\nu)/p$$
are probability laws and integration against $v$ gives exact moment agreement. Since $\tau\le\mu/p$, its moments have the claimed bounds.

### 3. Revealing the retained part

At a state with variance $s^24^{-n}$ split a dyadic cell into children. Vary the weight of the two normalized child laws. The variance of this mixture is concave, with quadratic coefficient minus the squared difference of child means. Express the current weight as a convex combination of the endpoints of the interval where variance is at least $s^24^{-n-1}$. Keep endpoints at equality. Each other endpoint is a single child. Descend into it, also descending through empty-sibling cases. The diameter bound forces finite termination at each step. The lower cell-mass test gives a density bound $K\le C_p(j+2)^2/|I|$ for any state enclosed at depth $j$. Its variance lies between $1/(32K^2)$ and $|I|^2$. Thus $j\le n+O_p(1)$ and $|I|\le C_p(n+1)^22^{-n}$. Use successive independent uniforms for the finite choices. The nested support argument of the card realizes the desired conditional laws. Choices can be made measurably in $t$ using interval integrals, monotone limits and quadratic roots with a fixed ordering.

## What fails on a box

**CHECKED.** Condition on the complement of a set of $m$ links with no plaquette containing two of them. The conditional factorization is exact. For example, take direction-one links whose three transverse coordinates lie in a cyclically nonadjacent subset of size $\lfloor D/2\rfloor$ in each transverse direction. This gives $m=D\lfloor D/2\rfloor^3$. Independent mixture labels now give
$$\Pr(\text{all retained}\mid\text{exterior})=(1-p)^m.$$
At fixed $p$ that tends to zero. Even within this independent set, demanding success at every link loses the scale. Sending $p$ to zero forfeits the uniform constants just proved. Each normalized conditional kernel also integrates to one. The part one would need for the pressure is the product of the **unnormalized** link integrals coupled through the exterior. Conditional moment matching alone says nothing about that product.

**CHECKED.** The variance-splitting rule by itself cannot distinguish weak U(1). For example at zero tilt the circular projection has atomless arcsine law. Mixture variance is equally concave, and splitting to any fixed positive target terminates by the same diameter argument. Its endpoint density is unbounded, so this observation does not import all the uniform density estimates. The argument about needing group discrimination concerns a completed proof, not the validity of a shared intermediate lemma. See the supplied obstruction inventory §8, note N3.

**ARGUED next experiment.** Keep the residual labels in the integral. For the independent set above the exact link integral, omitting the extensive plaquette constant, is
$$F(\beta|S|)=\frac2\pi\int_{-1}^1e^{\beta|S|x}\sqrt{1-x^2}\,dx.$$
The comparison after integrating this set is between exterior laws weighted by products of these factors. A useful next bound must control the connected change across a periodic seam after subtracting the bulk on both volumes. First check whether a proposed cancellation depends on the relative quaternion orientations in $|S|^2=6+2\sum_{i<j}S_i\cdot S_j$ and remains uniform when staples nearly cancel. A count of bad labels times a fixed local loss is extensive. No such seam estimate, uniform Wilson entrance, full-field construction or mass gap has been established here.

## A refinement that retains every link

**CHECKED by hand, added in this survey.** For this specific density the discarded component can be eliminated altogether. The tradeoff is one initial draw with a uniform exponential tail instead of a uniformly bounded first jump. After that, the support widths decrease geometrically, without the polynomial loss of the general lemma. Here is a criterion that also works for other laws.

Let a real random variable $Y$ have a density on a bounded interval of length at least two. Suppose $s^2=\operatorname{Var}Y\le C$ and every subinterval $I$ of length at most two has positive probability and satisfies
$$\operatorname{Var}(Y\mid Y\in I)\ge d_0|I|^2,\qquad d_0>0.$$
Set $\theta=d_0/(2(1+C))$. There is a realization using fresh uniforms with conditional means $M_n$ and deterministic conditional variances
$$V_0=s^2,\qquad V_n=\theta s^2\,4^{1-n}\quad(n\ge1),\qquad
E[(M_{n+1}-M_n)^2\mid\mathcal F_n]=V_n-V_{n+1}.$$
For all $n\ge1$,
$$|Y-M_n|,\ |M_{n+1}-M_n|\le 2\sqrt{V_n/d_0}.$$
If $Y\ge0$ and $E e^{\lambda Y}\le K$, then $E e^{\lambda M_1}\le K$ and $E e^{\lambda |M_1-M_0|}\le K^2$.

**Proof.** Partition the support interval into $\lfloor\text{length}\rfloor$ equal cells of lengths in $[1,2]$. Their conditional variances are at least $d_0>V_1$. Inside each cell use the endpoint-mixture procedure of §3 above down to variance $V_1$. Bundle the cell and the chosen terminal state into **one** draw. Conditional variance after this draw is identical for all choices. Do not expose the cell as a separate martingale step. Repeat the endpoint construction within the chosen state with the next target. Every state enclosed by $I$ is either a restriction or a mixture of the two normalized child restrictions. Its variance is at least $d_0|I|^2/4$ by total variance, regardless of the mixture weights. This proves the diameter bound. Finite branching at each depth for each fixed law, shrinking supports and the conditional test-function martingales give a realization as before. Conditional Jensen gives the exponential bounds. In particular, a uniformly bounded first draw for the scaled variables is unnecessary.

**Verification for the Wilson density.** Let $I=[l,l+h]\subseteq[0,2a]$, $0<h\le2$. On its central half, $y\ge(l+h)/4$ and $2a-y\ge(2a-l)/4$. The exponential there is at least $e^{-2}$ times its maximum on $I$. Thus $g_a$ on the central half is at least $e^{-2}/4$ times its supremum on $I$. The normalized conditional density there is at least $e^{-2}/(4h)$. The integral of $(y-c)^2$ over that half is minimized at the midpoint and is then $h^3/96$. We may take $d_0=e^{-2}/384$ for every tilt, including zero. The envelope in §1 gives a uniform $E e^{Y/4}$ bound. The field $x=1-Y/a$ inherits the schedule divided by $a^2$ for variances. This is an exact conditional sampling statement for the radial part, with constants independent of cutoff. It does not turn different color classes of links into independent variables.

## A nonabelian test and its limit

**CHECKED by hand.** In the same conditional link law let $V$ be the unit staple direction and write $U=WV$ with the quaternion $W$ having scalar part $x$. At zero staple choose any $V$. Given $x$, its axis is uniform. On the three-dimensional imaginary quaternions the conjugation action of $W$ has trace $4x^2-1$ (rotation angle $2\arccos x$). Rotational symmetry therefore gives
$$E[\operatorname{Ad}_U\mid\text{exterior}]
=\alpha(t)\operatorname{Ad}_V,\qquad \alpha(t)=\frac{4E_t x^2-1}{3}.$$
Here $\alpha(t)\ge0$ since the even part of the tilt is $\cosh(t|x|)$, increasing with $|x|$, and $E_0 x^2=1/4$ by spherical symmetry. Moreover
$$1-\alpha(t)=\frac4{3a} E_t[Y(2-Y/a)]\asymp 1/a.$$
The lower bound uses $Y\in[1/4,1]$ with uniformly positive probability. The upper bound uses the uniform first moment. This contraction uses the group action. For abelian U(1) the adjoint action is the identity.

For a fixed oriented loop $P$ of length $l$ with no repeated unoriented link, select at least $l/19$ of its links sharing no plaquette by greedy deletion (six plaquettes per link, at most three competitors per plaquette). Condition on all others. Independence and the operator norm bound on each conditional mean, also for reversed orientation, yield an absolute $c>0$ with
$$\left|E\,\mathrm{Tr}(\operatorname{Ad}_{U_P})\right|\le3\exp\!\left(-\frac{c\,l}{19(1+6\beta)}\right).$$
This is a perimeter estimate for bare loops. It follows from the one-link density alone, independently of the new variance schedule.

**CHECKED countertest.** For $f_P=\mathrm{Tr}(U_P)/2$ in the defining representation, $4 f_P^2=1+\mathrm{Tr}(\operatorname{Ad}_{U_P})$ pointwise. Thus $E f_P^2$ tends to $1/4$ if $l/(1+\beta)\to\infty$, even as the adjoint mean goes to zero. Two copies sharing a link have an invariant tensor $\sum_i e_i\otimes e_i$ in the tensor square of the adjoint representation. The single-copy factor cannot be charged twice there. This failure addresses a proposed factor-by-factor argument, not a lower bound for the mass or a counterexample to a gap. On a periodic torus a trace sums multiplicities over many modes. Neither the one-loop estimate nor a deterministic variance schedule bounds that sum.

### A matched abelian comparison

**CHECKED by hand.** The triviality of the U(1) adjoint is too weak a comparison. Use the same Wilson plaquette normalization, replacing the normalized trace by $\cos\vartheta$. In the local polar frame $x=\cos\vartheta$ again has exponential tilt $t$ against its zero-tilt law. Now the density of $Y=a(1-x)$, up to normalization, is
$$[y(2-y/a)]^{-1/2}e^{-(1-1/a)y}.$$
For $I=[l,l+h]$, $0<h\le2$, put $u=(y-l)/h$. Then $u(l+h)\le y\le l+h$ and $(1-u)(2a-l)\le2a-y\le2a-l$. Integrating the upper bound on the density costs $\int_0^1[u(1-u)]^{-1/2}du=\pi$. The conditional density throughout the interior of $I$ is at least $e^{-2}/(\pi h)$, hence one can take $d_0=e^{-2}/(12\pi)$. To bound the exponential moment at $1/4$ for $a\ge2$ split at $a$. On the near half integrate $y^{-1/2}e^{-y/4}$, and on the far half use $\pi\sqrt a\,e^{-a/4}$. The normalizer is bounded below on $[1/4,1]$. For $a<2$ the support already suffices. Thus even the full-law refinement survives this comparison.

Test charges one and two. The conditional coefficients $E_t\cos(q\vartheta)$ are nonnegative by expanding $e^{tz/2}e^{t/(2z)}$ on the unit circle. Their deficits from one are $E_tY/a$ and $2E_t[Y(2-Y/a)]/a$ respectively, both comparable to $1/a$ by the same interval and moment estimates. A three-dimensional complex representation with charges $1,1,-2$ therefore satisfies the same normalized trace bound up to the absolute constant. For a loop phase $\vartheta_P$, $E\cos^2\vartheta_P$ tends to $1/2$ in the same long-loop regime, by charge two. The contraction and the persistent second moment have abelian counterparts. In dimension $d\ge2$ the greedy factor changes from $19$ to $1+6(d-1)$ and the staple count to $2(d-1)$. Neither argument selects four dimensions. These calculations explain why I would not pursue bare perimeter decay as the gap input. The comparison is suggested by the twin test in the supplied purity crux card, §3. Its older projected purity target differs from the unprojected boxes used here.

## Spending a variance bound on the actual ratio

**CHECKED by hand.** Restrict the following test to even $D\ge4$. For $j=0,\ldots,4$ let $Z_j$ have its first $j$ periods doubled from $D$ to $2D$. All five use the same coupling. For doubling $j+1$, cut the undoubled direction into two slabs of thickness $D/2$. Write $F_j(x,y)$ for the unnormalized slab kernel on its two spatial boundary configurations, integrating all interior and normal links with Haar probability and assigning half of each boundary spatial plaquette action to each neighboring slab. Reflection in the time direction gives $F_j(x,y)=F_j(y,x)>0$. Fubini and gluing give $Z_j=\int F_j^2$ and $Z_{j+1}$ by integrating a cycle of four copies. This argument uses no projection onto a center sector.

Suppress $j$. Put $\mu(dx)=\|F(x,\cdot)\|_2^2\,dx/Z_j$, $v_x=F(x,\cdot)/\|F(x,\cdot)\|_2$ and $A(x)=v_x\otimes v_x$ in the real Hilbert space of square-integrable functions of two boundary configurations. Then $X\sim\mu$ is an actual slice of the undoubled Wilson torus. Expanding the square gives
$$\begin{aligned}
\delta_j&:=E\|A(X)-EA(X)\|_2^2\\
&=1-\int\langle v_x,v_{x'}\rangle^2\,\mu(dx)\mu(dx')
=1-Z_{j+1}/Z_j^2,\\
\Phi&=\sum_{j=0}^3 2^{3-j}[-\log(1-\delta_j)].
\end{aligned}$$
The last equality telescopes. Thus $\delta_j\le b:=1-e^{-1/1500}$ for each of the four aspect ratios suffices. This identity alone only changes the question. Its use here is to make a proposed error bound pay for the correct two-copy observable, including multiplicity.

### A bound on the cost of the fine radial draws

**CHECKED by hand.** Choose a set $J$ of spatial links in the slice with no two in one plaquette. Let $\mathcal H_0$ reveal the full torus except those links, and additionally their angular axes in their respective staple frames. Conditional on this information the $Y_i$ are independent with the densities in §1. Use the full-law construction separately on each. Write $\mathcal H_n$ for the additional knowledge through $n$ draws at each site and $V_{i,n}$ for the resulting scalar variance. For $n\ge1$,
$$R_{j,n}:=E\|A(X)-E[A(X)\mid\mathcal H_n]\|_2^2
\le \frac{\pi^2\beta^2}{\sqrt 2}\,
E\sum_{i\in J}\frac{\sqrt{V_{i,n}}}{a_i},\qquad a_i=1+\beta|S_i|.$$

To see the bound, vary one boundary link along a unit-speed great circle with polar angle $\vartheta$. For fixed $x$ the derivative of $\log F(x,y)$ is a term independent of $y$ from boundary spatial plaquettes, plus the conditional expectation of the derivative of the single inward time plaquette containing the link. The latter derivative has absolute value at most $\beta$ because half the real trace is a unit linear functional on quaternions. Differentiation under this finite integral is valid by compactness. Normalizing the row subtracts its mean score under $v_x^2\,dy$, so
$$\|\partial_\vartheta v_x\|_2^2=\operatorname{Var}_{v_x^2\,dy}(\partial_\vartheta\log F(x,y))\le\beta^2,\qquad
\|\partial_\vartheta A(x)\|_2^2=2\|\partial_\vartheta v_x\|_2^2.$$
For two coupled values on this arc, $|\cos\vartheta-\cos\vartheta'|\ge2|\vartheta-\vartheta'|^2/\pi^2$. Therefore their squared $A$-distance is at most $\pi^2\beta^2|Y_i-Y_i'|/a_i$. Resample one variable independently given $\mathcal H_n$. Its mean absolute change is at most $\sqrt{2V_{i,n}}$. For independent coordinates the total Hilbert variance is at most half the sum of these expected squared resampling distances. Indeed, reveal the coordinates successively, apply the independent-copy variance identity to each mean increment and use conditional Jensen over the unrevealed coordinates. This proves the inequality, including at vanishing staple.

**CHECKED scope and loss.** Since $V_{i,1}\le d_0/2$, it suffices to take $n\ge1$ with $\pi^2\beta^2|J|\sqrt{d_0}\,2^{-n}\le b/2$ to control this remainder uniformly by half the per-axis budget. The depth depends on the cutoff. In contrast the exact decomposition
$$\delta_j=\operatorname{Var}(E[A\mid\mathcal H_0])
+\sum_{k=1}^n E\|E[A\mid\mathcal H_k]-E[A\mid\mathcal H_{k-1}]\|_2^2+R_{j,n}$$
has no factors depending on depth. Here Hilbert variance means mean squared distance from the mean. The first two terms still need a combined bound $b/2$ under this allocation. Increasing $n$ simply moves variance into them. This is a tail estimate for a specified sampling scheme, with no estimate of the difficult large-scale part. It does not prove a cutoff-independent small total. The same derivative argument also works for circular links.

**ARGUED decision.** Start with the first term. A single normalized Hilbert test of the conditional mean with variance above $b/2$ rules out that allocation. For a refinement by a tree of blocks, the [subtree measure](../../../tools/subtree-measure.md) can allocate a separately established disjoint square bound among many overlapping queries. Applying it to orthogonal increments with total cost $\delta_j$ alone is circular. For [positive test domination](../../../tools/positive-port-witness.md), first close a second boundary against the proposed test and check the one-boundary cone and mass normalization again. A tensor product with a surviving shared singlet is a reason to test this before extrapolation. Neither auxiliary hypothesis has been established for these slabs.
