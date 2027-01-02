# What a low-overlap exchange would have to do

**ARGUED.** The first problem to test is whether a local change can erase the pairing of two periodic histories. The full free energy contains an extensive part that drops out of the question. The pairing is precisely where the remainder lives. The test below is a conditional calculation and a counterexample to one proposed rate. The Wilson estimate and the continuum gap remain open here.

## Which target

**CITED.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) asks for a nontrivial theory on Euclidean four-space for every compact simple group, with the specified quantum-field interpretation and a positive gap. A bare positive number extracted on a lattice supplies only part of that task. I see no reason to change the Clay target. Existence, the prescribed short-distance behavior and the gap must apply to the same theory.

**CITED from the supplied record.** In the team's cmtev-skeleton-r1.md §1, S1a fixes one construction witness and refinement and a physical upper bound $r>0$ **before** taking limits. For cofinally many refined periods $P$, at arbitrarily fine good meshes $N$ for each such period, it suffices to find an integer
$$
3\le D\le\min(r d_N,X_{N,P}),\qquad a_N=1/d_N,\quad X_{N,P}=P/a_N,
$$
at the prescribed positive $\beta_{N,P}$, the same on the two tori, with $\Phi_2\le1/100$. The side may vary under this cap. The S10 implication relies also on the named continuum and transfer premises. S1b has a different construction and an observable-specific conclusion. See also gap-obstruction-inventory.md §8. No replay of the team's external declarations was attempted.

**ARGUED.** Work first at SU(2) on even admissible sides. Requiring evenness is a sufficient subcase for this test. There is no rounding step from odd to even sides. The geometry works for many groups and cannot by itself explain a nonabelian gap. A proof for all groups would need separate control even for simple groups with trivial center.

## Exact observable for a doubling

**CHECKED.** Write $Z_i$ for a rectangular periodic partition function with $i$ of its four lengths doubled from $D$ to $2D$. Use Haar probability on every link and the same action throughout. In direction $i$ split the old period into two halves. Assume a real symmetric entrywise nonnegative, nonzero Hilbert–Schmidt half-period kernel $K$ on the spatial slice, with periodic traces $Z_{i-1}=\operatorname{Tr}K^2$ and $Z_i=\operatorname{Tr}K^4$ at that cross section. At the finite Wilson level, put half of each spatial boundary plaquette weight on each incident slab. Integrate interior links and the intervening longitudinal links. Reflection reverses the slab, inversion preserves Haar measure, and the real trace is invariant under inversion. Gluing restores each plaquette exactly once. Compactness and finite weights give bounded kernels. No uniform norm bound follows.

The joint density of two antipodal slices in a single history is $p(x,y)=K(x,y)^2/Z_{i-1}$ with the **pointwise** square. Take two independent histories, giving $P=p(x,y)p(x',y')$ in density notation. Let $S$ exchange $y,y'$ and $Q=S_*P$. Integrating the geometric mean produces a four-kernel cycle,
$$
A_i=\int\sqrt{P Q}=\frac{Z_i}{Z_{i-1}^2},\qquad
\Phi_2=16\log Z_0-\log Z_4=\sum_{i=1}^4 2^{4-i}(-\log A_i).
$$
All four terms are nonnegative. The four cross sections differ. In particular, a route estimate stated only for a cubic cross section needs an extension or a uniform comparison for the rectangles.

**CHECKED.** The optimal unnormalized cost of reaching a swap-invariant *weighted* law is
$$
\inf_{L\ge0:\,LP=S_*(LP)} E_P(L-1)^2=1-\int\frac{2PQ}{P+Q}.
$$
On a swapped pair with densities $p_0,q_0>0$, write $z$ for their common weighted density. Minimize $(z-p_0)^2/p_0+(z-q_0)^2/q_0$. The minimum occurs at $z=2p_0q_0/(p_0+q_0)$. Off common support the invariant density vanishes. The formula follows by symmetrizing the integral. The harmonic integral lies between $A_i^2$ and $A_i$ by Cauchy and arithmetic-geometric mean. Optimizing over arbitrary weights only changes the language of the difficulty. The library entries pairing-projection and replica-switch-2026-12-26-b08 already capture this comparison.

## A proposed certificate and its first veto

**PROVED in the Bose paper.** [Propositions 3.1 and 4.3](https://doi.org/10.5281/zenodo.25643796) combine [randomly translated winding routes](../../../tools/folded-routes.md) with a [hidden-label reassignment](../../../tools/cyclic-reassignment.md) to force a variance **lower** bound. Keeping an unordered set fixed under a relabeling is essential to that proof. It gives no automatic switch of the two visible Wilson pairings.

**CHECKED here.** For each rectangle use the assumptions and notation of [route-load](../../../tools/route-load.md). Construct proposals before revealing the remaining marks. They may be paired in the aggregate. Require their pooled accepted measure to be exactly invariant under the swap of the visible second slices. Require the conditional product of two proposal likelihoods against a *shared* sample to be at most $\exp(\kappa J)$ on double acceptance. Then a sufficient condition at each rectangle is
$$
B_i=\frac{\operatorname{Var}(a)+E[\mathbf1_A(e^{\kappa J}-1)]}{(E a)^2}\le1/1500.
$$
Indeed $A_i\ge1/(1+B_i)$, giving $\Phi_2\le\sum_i2^{4-i}\log(1+B_i)\le15/1500$. Unequal budgets can be used if the weighted sum fits. This changes the input from a count of successful routes to variation of their success probability and a two-route exponential moment. Conditional normalization is essential. For example, if the rejection probability is at most $\delta$, then $\operatorname{Var}(a)\le\delta$ and $E a\ge1-\delta$. A bound $C/n$ on the second term would give $B_i\le(\delta+C/n)/(1-\delta)^2$. Fix the number of physical blocks $n$ and constants before refinement. Neither the pooled symmetry nor this likelihood estimate has been proved for Wilson slabs.

**CHECKED here.** There is a necessary condition before constructing the full switch. Choose bounded probes $f_j$ odd under the swap, satisfying the miss and intersection conditions in route-load. Write $\mu=E_P f$, $\Sigma=\operatorname{Cov}_P(f)$, $d=e^\kappa-1$. The strongest linear combination in that test gives
$$
B_i\ \ge\ \mu^T(\Sigma+4I/d)^{-1}\mu .
$$
The matrix is positive definite. Substitute $b=(\Sigma+4I/d)^{-1}\mu$ in the inequality, or use zero when $\mu=0$. An estimate using fewer probes is still a veto. It cannot provide an upper certificate.

**ARGUED.** Take disjoint physical blocks with loop functions $F_j,G_j$ on the two slices valued in $[-1,1]$, and use
$$
f_j=(F_j(x)-F_j(x'))(G_j(y)-G_j(y'))/4 .
$$
**CHECKED.** Its mean is $\operatorname{Cov}_p(F_j,G_j)/2$ by independence of replicas. Estimate the means and covariance under the unswapped law. A certified value of the matrix expression above $1/1500$ kills the proposed common budget in that rectangle. The actual weighted sum may still fit. If one encounter can account for many probes, the multiplicity must enter the exponent. A global change of conditional normalizers can affect variables outside a geometric tube.

## A control that distinguishes group structure, and a blind spot

**CHECKED.** Use the half real trace of a loop and also the half real trace of the commutator of two loops with the same base point. Both are gauge invariant. For SU(2) write $U=a_0I+i a\cdot\sigma$, $V=b_0I+i b\cdot\sigma$ with real unit quaternions and Pauli matrices $\sigma$. Then
$$
\tfrac12\operatorname{Re}\operatorname{tr}(UVU^{-1}V^{-1})=1-2|a\times b|^2 .
$$
Indeed $\|UV-VU\|_F^2=8|a\times b|^2=4-2\operatorname{Re}\operatorname{tr}(UVU^{-1}V^{-1})$. In U(1) the commutator is identically one. For two independent Haar SU(2) elements the mean of the displayed statistic is $1/4$, since $E|a|^2=3/4$ and $E(a\cdot b)^2=3/16$. These are controls on the observable, with no assumption that Wilson loops are independent Haar variables.

**CHECKED counterexample.** A probe family restricted to commutators can miss the entire defect. On Haar SU(2) put $h(U)=\operatorname{sign}\operatorname{Re}\operatorname{tr}U$, assigning either sign on the null tie set. It is a fair sign by the center flip. The positive symmetric toy half-kernel
$$
K_t(U,V)=1+t h(U)h(V),\qquad 0<t<1,
$$
has eigenvalues $1,t$ on the orthonormal functions $1,h$ and vanishes on their orthogonal complement. Its one-history density is $1+\rho h(U)h(V)$, $\rho=2t/(1+t^2)$. Averaging over independent center flips at each endpoint makes this density one. Every probe invariant under those flips sees exactly the same independent law in the two pairings. Commutators of based loops have this invariance. The sign sees the pairing.

**CHECKED by two paths.** Direct integration over four signs gives affinity $1-\rho^2/2$ per coordinate. In fact, if the two first signs agree the conditional affinity is one. Otherwise it is the square of $\sqrt{1-\rho^2}$. The trace calculation gives $(1+t^4)/(1+t^2)^2$, the same value. For $N=n^3$ independent coordinates choose $\rho=1/(100\sqrt N)$, attainable by $t=\rho/(1+\sqrt{1-\rho^2})$. The actual deficit is at most $1/20000$ by the product bound. The sign probes in route-load force
$$
B_i\ge\frac{e^\kappa-1}{40000(e^\kappa+3)}.
$$
This excludes $B_i=O(1/n)$ for fixed positive $\kappa$ even in a model passing the one-rectangle goal. It does **not** exclude a sufficiently small constant budget. The example is a positive transfer model on a compact group, without the Wilson action. It tests the proposed implication only.

## What remains

**ARGUED.** Try the center-sensitive tests together with commutator tests on one blocked slice pair. The two have different blind spots. A promising result still needs a switch valid for *all* visible observables and a cutoff-uniform estimate on its cost. It must fail for a weak four-dimensional abelian theory somewhere in the input. An observable that vanishes there does not by itself supply that distinction. A separate issue for the Hamiltonian [shared return](../../../tools/shared-return.md) method is multiplicity. Eigenvalues $1$ and $1/2$ with the latter repeated $M$ times give a definite one-step gap yet $\operatorname{Tr}K^4/(\operatorname{Tr}K^2)^2=(1+M/16)/(1+M/4)^2\to0$.

**CHECKED scope.** [Routes.lean](../../../work/2026-12-26/b31/Routes.lean) and its log cover the square completion, the scalar load inequality, variance algebra, sign-channel polynomial and rational budget arithmetic. The probability, geometric and transfer arguments above were checked by hand. There is no kernel proof of the Wilson input or of the gap.
