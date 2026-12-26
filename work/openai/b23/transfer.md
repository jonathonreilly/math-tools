# What the packing lemma would have to detect in the Wilson problem

## Target and scope

**CITED.** The team's December skeleton (revision r1, §§0–1, S1a, S1b, S9 and S10) distinguishes two families. For the October full-field route fix a witness and refinement, then one physical bound $r>0$. At cofinally many periods $P$, for arbitrarily fine good meshes at each such period, seek $3\le D\le\min(r/a_N,P/a_N)$ at the specified positive $\beta_{N,P}$ on both untwisted tori. The scalar route fixes its own construction data and an integer multiplier before taking infinitely many passing cutoffs. Equal leading logarithmic asymptotics of couplings do not identify the families.

**ARGUED.** The clean question for either route is whether sufficient dependence can survive between opposite slices of a fixed physical box to obstruct the trace estimate. Below I restrict to even $D$ for a positive half-period amplitude. This is a sufficient subcase for the first route. On a scalar trajectory $D=rL^k$ with odd $L$ one can seek even $r$ from the outset. The [stopped endpoint test](#a-stopped-test-without-a-large-jump-hypothesis) below avoids the first attempt’s many-jump hypothesis. I have no cutoff-uniform bound on its Wilson costs at the required constant. In particular a proof on one family would still require its own spectral implication, field scope and short-distance checks.

## From four rectangles to positive measures

**CHECKED by hand.** Let $Z_j$ have the first $j$ sides doubled from $D$ at identical coupling. Telescoping gives
\[
 \Phi=16\log Z_0-\log Z_4
 =\sum_{j=0}^3 2^{3-j} h_j,\qquad h_j=-\log(Z_{j+1}/Z_j^2).
\]
Take axis $j+1$ as time for that pair. A positive symmetric transfer kernel $T$ gives $Z_j=\operatorname{Tr}T^D$ and $Z_{j+1}=\operatorname{Tr}T^{2D}$. For the Wilson action, one obtains this kernel by fixing the spatial links at both ends of one layer, splitting each spatial action in half and integrating every intervening temporal link against normalized Haar. Reflection and inversion of the temporal links give symmetry. Gluing layers integrates exactly the remaining spatial links. The finite-volume kernel is bounded and positive on a compact product. This calculation needs no uniform spectral claim.

With $K=T^{D/2}$, define a probability $\nu(dx\,dy)=K(x,y)^2\,dx\,dy/Z_j$ using pointwise squares and reference probability on each slice. Let $m$ be its marginal density and $\mu=m\,dx\otimes m\,dy$. Denote the affinity by $a=\int\sqrt{d\nu\,d\mu}$ using a common reference. The library's label-recovery and slice-affinity entries already compare this with purity. Here is the direction used, rederived for clarity. Let $M=K/\sqrt{Z_j}$ and $u=\sqrt m$. Then
\[
 a=\langle u,Mu\rangle\le\|M\|_{\rm op},\qquad
 a^4\le\operatorname{Tr}M^4= e^{-h_j}.
\]
Indeed $M$ is self-adjoint Hilbert–Schmidt and $\|u\|=1$. For total variation in the supremum-over-events convention, $1-a\le\|\nu-\mu\|_{\rm TV}$ by $\sqrt{xy}\ge\min(x,y)$. This step loses information, particularly for small smooth deviations.

## First attempt · a sufficient test and its cost

**CHECKED by hand.** Use any nested finite partitions generating the measurable space of slice pairs, or the full product Borel sigma algebra modulo null sets. On a cell $C$ put $d(C)=\nu(C)/\mu(C)$. Null cells may be dropped here. Fix a depth and mark some cells. For every mark $P$, require that conditional on $P$ under $\nu$, the probability that every subsequent cell through this depth has density at most $2d(P)$ is at least $1/2$.

The [band-free packing bound](../../../tools/density-retracing.md) with $S=16$ implies that the union $E$ of terminal atoms whose paths contain 23 marked cells with consecutive factors at least 16 has
\[
 \nu(E)\le(1-1/2+2/16)^{22}=(5/8)^{22}<1/20000 .
\]
Indeed the chance of any fall to one eighth of a mark's density is at most one eighth by summing first low cells. Without either such a fall or an upper exit the ratios are strictly below 16. The band-free estimate also permits smaller factors. For example for $S=4$ the exponential moment proof uses $b=12/11$ and gives at most $1/20000$ after 116 marks.

**ARGUED · Missing hypothesis.** For each rectangle and arbitrarily deep such partitions, require
\[
 \nu\{C\text{ terminal outside }E : d(C)>1+1/20000\}\le 1/20000 ,
\]
where braces mean the union of those cells. Marks may vary with depth. This would follow if almost every large terminal likelihood were forced to leave many successive witnesses. That forcing is the hard part.

**CHECKED.** On a terminal atom the positive difference is $\nu(C)(1-1/d(C))_+$. Its sum is at most $3/20000$ by separating $E$, the displayed exceptional set and the remaining cells. The increasing finite algebras recover total variation by approximation of measurable sets in $\nu+\mu$ measure. Hence
\[
 \Phi\le 15\cdot4[-\log(1-3/20000)]
 \le 180/19997<1/100.
\]
Only the numerical inequalities here and below are kernel checks in [Checks.lean](Checks.lean). The measure arguments are written proofs.

**CHECKED · Fast rejection test.** If a terminal atom is itself the last mark, its density is at least $S^{N-1}$ times that of the first. More generally the last mark may come earlier. If every cell on every path has density between $c$ and $C$ with $C/c<S^{N-1}$, no path qualifies, regardless of order or number of levels. In fact for any $U>0$, the $\nu$-mass of paths with $N$ witnesses and last witness density at most $U$ is bounded by $U/S^{N-1}$ by the disjoint first-low-cell argument at the root of density one. This is why many moderate contrasts would bypass the packing estimate. The test is a way to isolate rare large ratios. It does not solve the moderate part.

## A control on the same nonabelian group

**CHECKED by hand.** Let Haar $x\in SU(2)$ have eigenvalues $e^{\pm i\theta}$, $0\le\theta\le\pi$. Its first quaternion coordinate is $\cos\theta$. Uniform measure on the unit three-sphere is Haar because left and right multiplication preserve its round metric. Spherical coordinates give density $(2/\pi)\sin^2\theta$. Therefore $\phi(x)=2\theta-\sin(2\theta)$ is uniform modulo $2\pi$, since $\phi'=4\sin^2\theta$. This is a class observable.

For every even $D\ge4$ take $r=16^{-2/D}$ and
\[
 T_D(x,y)=\frac{1-r^2}{1-2r\cos(\phi(x)-\phi(y))+r^2}.
\]
It is strictly positive, symmetric, separately conjugation invariant and positive semidefinite. Expanding two geometric series gives eigenvalues $r^{|n|}$ on the orthonormal modes $e^{in\phi}$ and zero on their orthogonal complement. The vacuum is the constant mode. Every normalized diagonal of a positive integral power is uniform. The normalized excited diagonal and the vacuum density therefore agree on **every** partition, although their masses need not agree.

At the half period the Poisson parameter is $q=r^{D/2}=1/16$. All cell ratios for the *joint* measure lie between the pointwise extrema of $K^2/Z_j$, whose ratio is $(17/15)^4<16$. Yet
\[
 e^{-h}=\frac{(1+q^4)/(1-q^4)}
 {[(1+q^2)/(1-q^2)]^2}
 =\frac{(16^4+1)(16^2-1)^2}{(16^4-1)(16^2+1)^2}
 <99/100.
\]
Consequently $h>1/100$ uniformly in $D$. Even one factor-16 increase is impossible. This also refutes the proposed small bypass bound for general kernels, since that bound with $E$ empty would imply $h<1/100$. The mechanism deliberately retains an abelian mode. It disproves an inference from diagonal data, positivity and conjugation invariance. It is outside the Wilson family and says nothing against the mass gap itself.

## A stopped test without a large-jump hypothesis

**CHECKED · Preferred reduction.** The [stopped pairing lemma](../../../tools/stopped-pairing.md) is a new use of the first-exit idea. The source on stationary varifolds proves the geometric packing estimate. It makes no statement about transfer theory. Here take two independent samples $(x,y),(x',y')$ of the opposite-slice law $\nu$. Compare that law $P$ of the four variables with $Q$, obtained by interchanging $y,y'$. Their affinity equals $e^{-h_j}$ directly. The four kernel factors trace the cycle $x,y,x',y',x$. This retains a quadratic response to small perturbations and avoids the total variation step above.

Reveal $x,x'$ first. Both laws give them density $m(x)m(x')$, so the contrast starts at zero. Fix an order of spatial links. Reveal all of $y$ in that order and then all of $y'$ in that order. Given the starts, the two rows are independent under either hypothesis. For $y$, compare next-link conditionals of the two normalized rows of $K^2$ at $x,x'$ with the **same** prefix of $y$. For $y'$ reverse the rows and use the prefix of $y'$. Keep the cumulative odds through both rows. Every sampling expectation uses the half-and-half mixture of the two pairing laws.

Stop after the first updated odds outside $(1/16,16)$, including equality. Equivalently stop at absolute contrast at least $15/17$. Charge the conditional price $V$ of the entry at each step begun before exit, including the one that may cause it. Let $D_j$ be the resulting expected sum in rectangle $j$, $W=\sum_j2^{3-j}D_j$ and $c=225/289$. Then
\[
 \Phi\ge W/2,\qquad \Phi\le W/(c-W)\quad\text{if }W<c.
\]
For the first bound use $-\log(1-z)\ge z$. For the second use $-\log(1-z)\le z/(1-z)$ and $D_j\le W$. Consequently

- $W\le1/130$ implies $\Phi<1/100$, since $101\cdot289<130\cdot225$. In particular $D_j\le1/2000$ on each rectangle suffices.
- $W>1/50$ rules out the requested inequality on that box. Even the charge from a partial reveal gives a lower bound on $W$ if that reveal is used first. Omitting unresolved coordinates is safe in the rejection direction only.

**CHECKED · Control.** The two-copy likelihood in the Poisson example is a ratio of products of two squared kernel values. To check whether it can exit one must square the **single** likelihood range factor. Thus the odds in either direction are at most $(17/15)^8<16$, including under every partial observation by averaging. Even with no exit, $D_j\ge c(1-e^{-h_j})>225/28900>1/2000$. This is a concrete obstruction from moderate likelihoods alone.

**CITED · Noncommutative diagnostic.** The library entry two-axes compares the one-link Hellinger loss $\ell$ to four left-translation averages on the two copies of $\mathrm{SU}(2)$. For clarity let $F(g,k)=\sqrt{p(g)q(k)}-\sqrt{q(g)p(k)}$ in Haar coordinates. Let $P_a^{(i)}$ average the $i$th variable on the left by the diagonal circle or its rotation to the orthogonal Pauli axis. The cited estimate gives $\ell\le E=\sum_{a,i}\|(I-P_a^{(i)})F\|^2\le16\ell$. The moves can be realized as commutators with an element inverting each circle. In an abelian group these commutators do nothing.

**ARGUED · Actual missing estimate.** Let $U$ be the sum of $E$ over pre-exit histories with the same mixture probabilities and rectangle weights as $W$. By the local price estimate $W\le(64/27)U$. Thus $U\le27/8320$ would suffice. This calls for cancellation of the change in *relative* conditional laws under the commutator moves in the Wilson slab. Bound the sum in a fixed physical box along a specified trajectory. A constant bound per link still grows like the spatial slice. Charging the two absolute forces separately loses the cancellation even when the rows agree. No such estimate for $U$ or $W$ is proved. The conditional comparison is a way to specify and reject proposed estimates, with no assumption of many jumps, spectral simplicity or label separation.

## Which transfers remain worth trying

**ARGUED.** First isolate moderate contributions using actual noncommuting plaquette interactions. A torus average on class functions acting by conjugation alone leaves the control above unchanged. Large ratios can be treated separately by the stopping result if their witnesses exist. A second approach is to seek [integrated cancellation](../../../tools/weyl-variance.md) of drift errors before taking absolute values. The Wilson weight introduces a derivative of the action in integration by parts, so the divergence-free tensor is a genuine missing input.

**CHECKED · A limit on the determinant approach.** For a translation-invariant finite-range scalar walk with fixed step weights periodized on a four-torus, $\operatorname{tr}G_D^k=D^4\sum_{m\in\mathbb Z^4}w_k(Dm)$, where $w_k(x)$ is the total weight of length-$k$ walks from zero to $x$ in the cover. Thus $16\operatorname{tr}G_D^k-\operatorname{tr}G_{2D}^k=(2D)^4\sum_{m\notin(2\mathbb Z)^4}w_k(Dm)$. For nonnegative steps with sum $\rho<1$ and maximum sup step $b>0$, the absolute log-determinant difference is at most $(2D)^4\rho^{\lceil D/b\rceil}/(1-\rho)$ by expanding the logarithm. Contractible walks have canceled first. At $\rho=1$ this estimate fails, and at $\rho=1-c/D$ its upper bound grows. The [two-endpoint moment argument](../../../tools/block-logdet.md) retains this cancellation only with compatible laws for the paired products. The identity is for the periodized walk. A representation controlling interacting Wilson pressures in this way is open.
