# A test for a divergence bound on the four boundary fields

**ARGUED decision.** Try [the Hessian flux method](../../../tools/hessian-flux.md) on the squared difference of two pairings of boundary fields. On the one-loop model below a single coefficient fails even when the target is true. Separating the terms by their spherical Laplace eigenvalues gives a successful certificate. Two independent copies already defeat the target at the same coupling. **CHECKED on Wilson boxes.** The [concentration bound](../../../work/2026-12-26/b39/bandwidth.md) rules out a fixed improvement from this unweighted angular correction as the cutoff is removed. The density-weighted alternative below remains open.

**CITED scope.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require a nontrivial full theory with the appropriate local fields, short-distance behavior and finite positive gap, for each compact simple gauge group. The formulation gives no reason to replace that goal. LANE, cmtev-skeleton-r1.md §§0–1, distinguishes the full-field route S1a from S1b's scalar consumer. I use S1a as a test. Fix one construction and refinement, then a physical upper scale $r$ before choosing periods. At cofinally many periods $P$, require arbitrarily fine good meshes of spacing $a$ with a side $3\le D\le\min(r/a,P/a)$ at the construction's own positive coupling. My half-slab test restricts to even $D$ and so is only sufficient. The scalar alternative in S1b needs one fixed integer multiplier of the reference lattice scale and infinitely many passing indices. Transferring results across those families would require its own proof.

## Where a strictly local comparison fails

**CHECKED by hand.** Let $\mathcal A_L$ be the sum of $1-\operatorname{Re}\mathrm{tr}(U_p)/2$ over geometric plaquettes of the periodic side-$L$ box and use probability Haar on links. At fixed $\beta$ add any smooth weighted divergence
$$H_L=\mathcal A_L+\mathrm{div}\,X_L-\beta\langle\nabla\mathcal A_L,X_L\rangle.$$
Its expectation under the Wilson law is the mean action. For $\Phi=16\log Z_D-\log Z_{2D}$, one has $\partial_\beta\Phi=\mathbb E H_{2D}-16\mathbb E H_D$ by differentiation and integration by parts.

Suppose $H_L$ is a sum over translates of the **same** density at the two sizes, with oriented link basepoints in a cube of coordinate span $s$ and $D>2s$. Suppose the desired pointwise comparison is
$$H_{2D}(y)-\sum_{i=1}^{16}H_D(x_i)\le\eta$$
for all independent choices of the configurations. Periodically repeat a maximizing small configuration as $y$ and minimize each small term. Necessarily $16\operatorname{osc} H_D\le\eta$. At zero tolerance $H_D$ is constant. Then $H_{2D}$ is constant as well. Indeed, under **product Haar** the variance per site is the sum of covariances of the local density with its translates. Only translations sharing a link can contribute. Every such displacement has a unique representative in $[-s,s]^4$ and the two supports have the same identifications at both sizes. Thus both variances per site coincide. Continuity and full support finish the argument. Means per site also agree. At zero tolerance the pointwise comparison can therefore only be equality. The reversed sign has the same obstruction.

This excludes a specific independent pointwise comparison, including one with a sophisticated local divergence. It leaves couplings of the configurations, larger supports, averaged errors and nonlocal boundary fields available. A derivative bound at one coupling would in any case need integration or an anchor.

## Move the comparison to a common boundary

**CHECKED by hand.** Double the four directions one at a time, writing $Z_j$ for the box with $j$ doubled sides. On each remaining axis cut the undoubled period into two half-slabs. Let $K(x,y)>0$ be the real symmetric weight between spatial link configurations $x,y$ obtained by integrating interior and temporal links, with half of the spatial boundary action assigned to each slab. Reversal and Haar inversion give symmetry. Gluing integrates all shared spatial links once. With $A=K(x,y)K(x',y')$, $B=K(x,y')K(x',y)$ put
$$m=(A^2+B^2)/2,\qquad G=(A-B)^2/2,\qquad f=\log(A/B).$$
For product Haar on these four boundaries,
$$\int m=Z_j^2,\quad \int AB=Z_{j+1},\qquad
d_j=\frac{\int G}{\int m}=1-\frac{Z_{j+1}}{Z_j^2},\qquad G/m=1-\operatorname{sech}f.$$
In particular
$$\Phi=\sum_{j=0}^3 2^{3-j}[-\log(1-d_j)].$$
The sufficient budget $d_j\le\epsilon=1/1501$ gives $\Phi\le15/1500$ since $-\log(1-d)\le d/(1-d)$.

**CITED prior work.** LIBRARY entries pairing-projection-2026-12-26-b00.md and independent-boundaries.md already use the exchange identity. The midpoint-flux.md trial compares a two-boundary density with the product of its marginals. The threshold-flux.md trial uses separate drifts on two likelihood tails. Here the test uses a pointwise upper bound for a four-boundary integrand, with freely chosen smooth flux $X$ and optional averaging over a Haar-preserving involution. If bars denote this averaging, then
$$\bar G+\mathrm{div}\,X\le\epsilon\bar m$$
suffices by integration. The observable is nonlocal. Solving a Poisson equation with its unknown mean as input would be circular. The test below specifies $X$ from a known quadratic instead.

## One loop, one failed choice and a working choice

**CHECKED finite example.** Give a unit sphere $S^{n-1}$ its round metric and probability volume, using $n=4$ for unit quaternions and $n=2$ for the circle. Let $u(x)$ be the first coordinate, half the fundamental trace in SU(2) and the real part in U(1). This is a class function. Write $u,u',v,v'$ for the four values. Use
$$K(x,y)=\exp(tuv),\qquad t=1/16,\quad Q=(u-u')(v-v'),\quad f=tQ.$$
I chose this kernel for a finite test. I have no derivation of it from a Wilson slab. Average over $(y,y')\mapsto(-y,-y')$. Write $a=\log A,b=\log B$. Then
$$\bar G=\cosh(a+b)(\cosh f-1),\qquad
1\le \bar m=\cosh(a+b)\cosh f\le\cosh(4t)\le(1-8t^2)^{-1}.$$
The last two bounds follow from $\bar m=(\cosh 2a+\cosh 2b)/2$ and $(2k)!\ge2^k$. By the series lower bound and $1-\operatorname{sech}f\le f^2/2$ (integrate $\operatorname{sech}f\tanh f\le f$ for $f\ge0$),
$$t^2 Q^2/2\le\bar G\le C Q^2,\qquad C=t^2/[2(1-8t^2)]=1/496.$$

**CHECKED failure of a one-parameter flux.** Before averaging try $X=c\,m\tanh f\,\nabla f$ with one real constant $c$ on the product of the four spheres. At $u=u'=0,v=1,v'=-1$, $f=0$ and $|\nabla f|^2=8t^2$. The comparison divided by $m$ forces $8ct^2\le\epsilon$. At $u=v=1,u'=v'=-1$ the gradient vanishes and $\Delta f=-2(n-1)f$ since each bilinear term uses two independent coordinates. Thus
$$1-\operatorname{sech}(4t)\le\epsilon+8(n-1)ct\tanh(4t)\le(1+4(n-1))\epsilon.$$
For the last inequality a negative $c$ only decreases the right side. But the left side is at least $8t^2/(1+8t^2)=1/33$, which exceeds $13/1501$. Even in SU(2) no such $c$ works. Both point tests persist under the simultaneous sign average.

**CHECKED repair.** Decompose
$$(u-u')^2=L_0+L_1+L_2,\qquad
(L_0,L_1,L_2)=(2/n,\ u^2+u'^2-2/n,\ -2uu').$$
Let $R_i$ be the analogous terms in $v,v'$. The eigenvalues of $-\Delta$ are $\lambda_0=0,\lambda_1=2n,\lambda_2=2(n-1)$, using $\Delta u=-(n-1)u$ and $|\nabla u|^2=1-u^2$. Define
$$\Psi=\sum_{(i,j)\ne(0,0)}\frac{L_i R_j}{\lambda_i+\lambda_j},\qquad X=C\nabla\Psi,$$
with indices from zero to two. Then $-\Delta\Psi=Q^2-4/n^2$ exactly. This makes
$$\bar G+\mathrm{div}\,X\le4C/n^2\le(4C/n^2)\bar m.$$
The constant term is known by symmetry. The computation uses the other terms of the majorant before taking any absolute derivative estimates.

| Model | CHECKED bounds on $d=\int G/\int m$ | Decision at $1/1501$ |
|---|---|---|
| One SU(2) trace | $31/65536\le d\le1/1984$ | passes |
| One U(1) real part | $d\ge31/16384$ | fails |
| Two independent SU(2) trace kernels, tensor product | $d_{\otimes2}=1-(1-d)^2\ge1-(1-31/65536)^2$ | fails |

For the lower bounds integrate $\bar G\ge t^2Q^2/2$ using $\mathbb E Q^2=4/n^2$, then use the upper bound on $\bar m$. Purity multiplies on tensor products by Fubini. The distinction between groups in this example comes only from their normalized character variances. It is not evidence of nonabelian confinement.

## A falsifiable Wilson test

**ARGUED, open.** Take one simple spatial winding loop on each cut and use a selected link per copy as its holonomy coordinate, holding all other links fixed. Left and right multiplication and inversion preserve Haar and the round metric. Average the *actual* $G,m$ by changing the signs of the two selected second-cut holonomies. No invariance of the Wilson density under this flip is assumed. Allow a smooth nonnegative amplitude $W$ depending only on the other links. For $n=4$ use the flux $CW\nabla\Psi$ in the selected variables only. Define
$$R=\bar G-\bar m/1984-CW(Q^2-1/4).$$
A sufficient estimate is $\int [R]_+\le(483/2977984)\int m$ at every required shape and cutoff. This follows by integrating away the centered polynomial. In the model $W=1$ suffices with $R\le0$. In a true slab this is an extra hypothesis, possibly much more demanding than the original defect. A lower test independent of $W$ is to average the signed residual over the four selected links first and integrate its positive part over the others. Jensen makes this a lower bound on the cost of every such trial. If it exceeds the budget, discard the whole one-loop family. The two-copy example already rules out any argument summing a fixed allowance separately for every mode.

**CHECKED optimum.** Set $F=\bar G-\bar m/1984$, $s=C(Q^2-1/4)$. Over measurable amplitudes at each exterior $z$, minimize $\int[F-Ws]_+$ by taking a weighted median of $F/s$ with weights $|s|$ on the selected links, clipping the answer at zero. The signed integral is fixed, so this minimizes the absolute residual. The [swap tool](../../../tools/swap-flux.md) gives the exact dual witnesses. Even with this optimum, [the degree bound](../../../work/2026-12-26/b39/bandwidth.md) limits the improvement over $W=0$ to $36(276+24\log(\beta)/V)/\beta$ after normalization. This tends to zero uniformly in the box. It rules out repairing any fixed positive shortfall by this family.

**ARGUED alternative.** Use the probability law $d\mu=\bar m\,d\mathrm{Haar}/\int m$ and its conditional law on the selected links. Fit the same way with $f_*=\bar G/\bar m-1/1984$ and $s_z=Q^2-\mathbb E_\mu(Q^2\mid z)$. The subtracted term in the Haar integral now contains $\bar m$. Its centering uses only the pairing density. The cheapest rejection test is $\mathbb E_\mu[(\mathbb E_\mu[f_*\mid z])_+]>483/2977984$. If it passes this first screen, try the stronger dual test from the swap tool. The remaining task is a **uniform upper bound** on the fitted cost, with a mechanism specific to the nonabelian theory. Neither this bound nor the needed cutoff sequence has been obtained.

**CHECKED scope.** The analytic arguments here are by hand. [Flux.lean](../../../work/2026-12-26/b39/Flux.lean) checks the integer telescoping, scaled budget, elementary mode expansions and cleared thresholds. [Tensor.lean](../../../work/2026-12-26/b39/Tensor.lean) checks the cleared two-copy comparison. Flux.log and Tensor.log give the exact axiom reports from Lean 4.33.1. No sphere calculus, Wilson integration, convergence, gap implication or geometry is encoded in these declarations.
