# A finite test of the Wilson pressure difference

**ARGUED.** A useful question for the full-field route is whether observing the opposite slice can change the conditional law of the next link by a total amount that stays small at arbitrarily fine cutoff. The sum below uses the actual prefix laws. It needs neither a worst-case exterior estimate nor a product approximation to the interacting slice. The new input that would have to be proved is in §4.

**CITED.** The [Clay formulation, §4, p. 6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf) asks for existence with suitable axioms, a nontrivial theory and a positive gap for each compact simple group. There is no compelling reason to replace the spectral target. What needs specification is which continuum theory receives an estimate and how that theory is identified as Yang–Mills. A scalar sector can miss orthogonal excitations. The logarithmic pressure difference is a sufficient entrance to a particular argument, not a definition of the mass gap.

**CITED.** In the supplied `cmtev-skeleton-r1.md`, S1a fixes the October witness and refinement, then $r>0$, before cofinally many periods $P$ and arbitrarily fine good meshes at each such period. At a pair $(N,P)$ use one positive $\beta_{N,P}$ throughout and choose $3\le D\le\min(r/a_N,P/a_N)$. Take mesh limits before volume limits. S10 has further construction and propagation inputs. S1b fixes the construction parameters, one $g_0$ and one integer $r$ before infinitely many $k$ with $D=rL^k$. Its direct output via S9 concerns the selected smeared energy hierarchy. There is no inference between those two families here. The cited record is a specification. Its source builds and claims were not independently replayed.

## 1. Four doublings and a probability law

**CHECKED by calculation.** Restrict the test to even $D\ge4$. This extra restriction makes a half cylinder available. Let $Z_j$ have its first $j$ axes doubled, at the same coupling and probability Haar normalization. The action gives one factor $\exp[-\beta(1-\mathrm{Re\,tr}(U_p)/2)]$ per geometric plaquette. With $R_j=Z_{j+1}/Z_j^2$,

$$
 16\log Z_0-\log Z_4
 =\sum_{j=0}^3 2^{3-j}(-\log R_j).
$$

For each $j$ take the next axis as time. The one-step transfer kernel integrates the temporal links in that layer, puts the full weight of crossing plaquettes there, and half the spatial plaquette action on each end. It is real, pointwise positive and symmetric by time reversal and Haar invariance. The finite product of compact groups gives a bounded kernel. Gluing integrates each spatial slice once and restores two halves of each spatial plaquette. Thus for $K=T^{D/2}$,

$$
 Z_j=\mathrm{Tr}\,K^2=\iint K(u,v)^2\,du\,dv,\qquad
 Z_{j+1}=\mathrm{Tr}\,K^4.
$$

Set $p(u,v)=K(u,v)^2/Z_j$. This is exactly the joint density of the two antipodal slices on the shorter torus. Let $m$ be its common marginal and $P^u(v)=p(u,v)/m(u)$. For independent $u,u'$ of density $m$ let $A=\int\sqrt{P^u(v)P^{u'}(v)}\,dv$. Expanding the square and cancelling $m(u)m(u')$ gives

$$
 R_j=\mathbb E A^2,\qquad
 1-R_j=\frac{1}{2Z_j^2}\int
 \big[K(u,v)K(u',v')-K(u,v')K(u',v)\big]^2\,du\,du'\,dv\,dv'.
$$

This second equality uses two independent copies and a swap. An expansion into separate positive upper bounds on all four terms would lose the cancellation.

## 2. Reveal links without dividing by a small prefix probability

**CHECKED by calculation.** For fixed $u,u'$ and the same order in the two rows, let $P_i,Q_i$ be their marginal densities on the first $i$ coordinates of $v$. Write $s$ for a prefix, $p_i(g\mid s),q_i(g\mid s)$ for the conditional densities of the next link. Set $A_i=\int\sqrt{P_iQ_i}$ and $A_0=1$. Define

$$
 \delta_i(s)=\tfrac12\int(\sqrt{p_i}-\sqrt{q_i})^2\,dg,\qquad
 C_i=\int\sqrt{P_{i-1}Q_{i-1}}\,\delta_i(s)\,ds .
$$

Multiplying each conditional density by its prefix marginal gives $A_{i-1}-A_i=C_i\ge0$. The prefix factor is the **geometric** mean. Replacing it by a supremum or sampling prefixes from just one row could lose everything. For $B_j=\sum_i\mathbb E C_i$ the exact identity and its two-sided comparison are

$$
 B_j\le 1-R_j=\sum_i\mathbb E[(A_{i-1}+A_i)C_i]\le2B_j .
$$

Indeed $B_j=\mathbb E(1-A)$, and $1-A^2$ lies between $1-A$ and $2(1-A)$. For a coarse partition obtained by stopping halfway, its accumulated drop in $\mathbb E A_i^2$ is a lower bound for the final deficit. This lets a short calculation reject a proposed budget before every link is exposed.

**CHECKED.** If all four $B_j\le1/3200$, each $R_j\ge1599/1600$. Using $-\log(1-x)\le x/(1-x)$ gives
$$
 \Phi_2\le15/1599<1/100.
$$
A more permissive sufficient condition is $\sum_j2^{3-j}\,2B_j/(1-2B_j)\le1/100$ with $2B_j<1$. Conversely $\Phi_2\ge\sum_j2^{3-j}B_j$. A partial sum already above $1/100$ rules out that particular box. A failure of the equal allocation alone does not.

**Source of the idea.** [Reinforced walk, §3.2](https://raw.githubusercontent.com/nitromannitol/Vertex-Reinforced-Walk-Homogenization/main/paper/vrjp.pdf) compares square roots before taking an average. [Conditional cluster comparison](../../../tools/cluster-covariance.md) retains the original coefficients in a telescoping argument. The identities here are a separate derivation. Neither paper asserts a Wilson estimate.

## 3. What gauge symmetry actually buys

**CHECKED by calculation.** Reveal a spanning tree of the spatial graph of $v$ first. Gauge transformations on $v$ extend to the full lattice while acting trivially on $u$. With the root fixed the remaining vertex transformations act freely and transitively on assignments to this tree. Successively integrating Haar transformations from the root shows that tree coordinates have product Haar law for every $u$. Every tree contribution is zero. One may equivalently fix the tree and use the remaining chords as coordinates. A torus with $V$ spatial vertices and $3V$ positive spatial links still has $2V+1$ chords.

After fixing the tree, simultaneous conjugation remains. The first chord has a class density. Once a noncentral chord has been revealed, its stabilizer is generally smaller. Further independently uniform conjugations cannot be assumed. For an actually independent Haar $g$ and an irreducible character of dimension $d_\ell$, averaging the representation matrix of a conjugate gives a scalar by Schur's lemma, hence
$$
 \int\chi_\ell(XgYg^{-1})dg=\chi_\ell(X)\chi_\ell(Y)/d_\ell.
$$
Taking both matrices equal to the identity saturates the normalized character bound. More sharply, take $X=Y=\mathrm{diag}(i,-i)$ in the defining representation of SU(2). Conjugacy distributes its imaginary quaternion axis uniformly on the sphere. The trace of the product is $-2n_3$, with mean zero and second moment $4/3$ since the three squared coordinates sum to one. Reusing the same orientation twice gives a nonzero singlet contribution. Multiplication of the two means is false. This is an immediate test for proposed independent character gains.

## 4. A specific conditional force estimate to seek

**ARGUED, open.** In one prefix comparison abbreviate the conditional densities by $p,q$, put $d\mu=(p+q)dg/2$ and $h=(p-q)/(p+q)$. Their integral normalization gives $\int h\,d\mu=0$. For any common invariant metric,

$$
 \tfrac12\int h^2\,d\mu\ \le\
 \delta=\int(1-\sqrt{1-h^2})\,d\mu\ \le\ \int h^2\,d\mu,\qquad
 \nabla h=\tfrac12(1-h^2)(\nabla\log p-\nabla\log q).
$$

Let $F_g$ be the gradient in the next link of the log Wilson weight. For a tangent vector $X$ differentiate at $g\mapsto e^{tX}g$. The component is $\beta/2$ times the sum of derivatives of the real plaquette traces containing that link. Differentiation through the finite integral is legitimate by compactness and smoothness. Thus

$$
 \Delta_i(g)=\nabla\log p-\nabla\log q
 =\mathbb E[F_g\mid u,s,g]-\mathbb E[F_g\mid u',s,g].
$$

Terms already fixed by $s,g$ cancel. In particular after all other spatial links on that slice are exposed, only the two temporal plaquettes through this link remain in the difference. The local weight still affects the measure used to average it.

If a computable constant $c_i(u,u',s)$ gives $\int h^2d\mu\le c_i\int|\nabla h|^2d\mu$ **for this contrast**, it suffices, in each rectangle, to show

$$
 \sum_i \mathbb E_{u,u'}\int\sqrt{P_{i-1}Q_{i-1}}\,
 c_i\int (1-h^2)^2|\Delta_i|^2d\mu\,ds\ \le\ 1/800 .
$$

The factor $1/4$ turns this into $1/3200$. This is a target for a proof. Taking $c_i$ to be the ratio of the two integrals would merely restate the difficulty. A uniform lower density bound of order $e^{-C\beta}$ can ruin the estimate. At fixed physical side there are order $D^3$ terms. A constant bound per link is insufficient. One possible test is to put coarse holonomies first, then refine inside smaller regions and sum the actual weighted costs by scale. The arguments in the supplied obstruction inventory, especially L3 and L8, warrant checking any use of a whole-slice product reference or an all-functions contraction. The reduction here supplies neither estimate.

**CHECKED falsifier.** Any real test $f$ on one conditional link gives
$$
 (\mathbb E_p f-\mathbb E_q f)^2
 \le 4\delta(\mathbb E_p f^2+\mathbb E_q f^2)
$$
by factoring $p-q$ and using Cauchy–Schwarz. Use a normalized trace of a closed loop through that chord, with its other links already known. Integrate this lower bound with the same prefix weight. A large first contribution refutes that budget. For the upper bound, reject a proposed contraction if it survives unchanged for weak four-dimensional U(1). All the scalar identities above do survive. The needed selective input must enter the force correlations or the control of the actual conditional laws.

## 5. Checks and negative controls

**CHECKED.** For $K=\left(\begin{smallmatrix}4&3\\3&4\end{smallmatrix}\right)$, the two different normalized rows have affinity $24/25$, $B=1/50$ and $R=2402/2500$. Thus $1-R=(49/25)B$ and replacing 2 by 1 in the sufficient condition is unsafe.

**CHECKED.** A second test uses a spatial circle of one link, one periodic time direction, a finite group of size $n$, and plaquette weight $1+nb\,1_{\{e\}}$ with $b>0$. Integrating the temporal link gives kernel $T(g,g')=1+b\#\{h:gh=hg'\}$ relative to uniform measure. As an operator this is constant projection plus $b$ times projection onto class functions. If $c$ is the number of conjugacy classes, then $Z_D=(1+b)^D+(c-1)b^D$. With $b=1,D=4$ the [independent periodic sum and kernel calculation](../../../work/anthropic/b01/slice_test.py) give the following results.

| Group | $Z_4$ | $Z_8$ | $R$ | $B$ rounded |
|---|---:|---:|---:|---:|
|$S_3$|18|258|43/54|0.11233305|
|$C_6$|21|261|29/49|0.23809524|

The script enumerates all periodic sequences of conjugacy classes using their sizes, separately computes the kernel from group multiplication, checks the squared minors with exact fractions, then reveals identity versus nonidentity and finally the full element. The conditional split is checked to absolute error below $10^{-48}$ using decimal arithmetic. The $S_3$ slice marginal takes three different values. With $b/D\to\infty$ even the noncommutative case has $R\to1/c$. Conjugacy averaging alone fails. This is a toy counterexample to a mechanism, with neither the dimension nor the action of the target theory.

**CHECKED in Lean 4.37.1.** [Purity.lean](../../../work/anthropic/b01/Purity.lean) with log proves the finite rational refinement identity, the weighted bound, the four-term telescoping identity, the rational budget and the two-row example. [Contrast.lean](../../../work/anthropic/b01/Contrast.lean) with log proves the minor and contrast polynomial identities and checks the two numerical fractions. The refinement theorem assumes the rows are normalized. It does not build the conditional probabilities. No formalization of Haar disintegration, the logarithm bound, infinite-volume physics or the missing estimate is claimed. Initial Lean elaboration failures were corrected. Their logs are retained separately.

**ARGUED conclusion.** The most diagnostic test is a coarse neutral loop followed by one adjacent loop with shared orientation. The matched conditional laws, their prefix weights, and the extra singlet from the shared orientation must all be present. No uniform suppression was obtained. Even success would still require the selected construction and its spectral implications, then a treatment of the other compact simple groups.

## 6. A bounded SU(2) test without a conditional Poincaré constant

**ARGUED.** The [two-axis estimate](../../../tools/two-axes.md) gives a second route, avoiding the gradient in §4. Let $a=\sqrt p,b=\sqrt q$ at a fixed prefix and $F=a\otimes b-b\otimes a$. For each coordinate independently average left translation by a uniform element of either of two perpendicular maximal tori. The card specifies their matrices. Write $E$ for the sum of the four squared projection defects. Each is half the mean squared change under the corresponding randomly chosen commutator since the averaging operator is an orthogonal projection.

**CHECKED by hand.** Antisymmetry ensures $\int F=0$ even when $\int a\ne\int b$. For one coordinate the compact group decomposition reduces the test to a pair of fixed lines, with overlap at most $1/2$ on every nontrivial irreducible. The [polynomial realization, §1](https://www.math.columbia.edu/~woit/notes10.pdf) identifies the overlap with the absolute middle coefficient of $2^{-l}(Y^2-X^2)^l$ at degree $2l$. There is no fixed line at odd degree. For positive even $l=2n$ the absolute coefficient equals $\prod_{k=1}^n(2k-1)/(2k)$. The maximum $1/2$ occurs already at degree four. A separate check of the resulting single-coordinate constant is available there. For unit fixed vectors with phases aligned and inner product $1/2$, their sum has eigenvalue $3/2$ under the sum of the two projections.

Applying the two one-coordinate bounds and subtracting the norms of the orthogonal one-variable means gives
$$
 \delta=1-\langle a,b\rangle \le \tfrac12\|F\|^2\le E\le16\delta.
$$
[Axes.lean](../../../work/anthropic/b01/Axes.lean) and log check the all-index product inequality, the rational scalar steps of the projection and tensor bounds, and the exterior-product expansion. The identification of the representations and Haar integral arguments remain hand arguments.

**ARGUED.** Replace each $\delta_i(s)$ in §2 by $E_i(s)$ for an upper test and by $E_i(s)/16$ for a lower one. This introduces no dependence on the number of representations. It is crucial to subtract before taking norms. Even for $p=q$ highly localized near the identity, the individual torus variations can be large while $F$ vanishes identically. A contraction of each separate row is therefore asking for more than is needed.

For U(1) the literal commutator experiment has $E=0$ even for $p\ne q$, so the inequality fails there. Replacing commutators by unrestricted left shifts restores a scalar comparison on the circle. A proof which uses nothing about how noncommuting changes enter the **conditional Wilson weights** would still face the abelian objection. No estimate for that step follows from this fixed geometric constant.
