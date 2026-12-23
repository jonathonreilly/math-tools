# A test on the full transfer trace

**ARGUED.** Start with the untwisted SU(2) tori. Ask how much changing the opposite slice changes successive conditional laws of *loop* variables. This keeps the multiplicities in the finite trace. The first unresolved bounds are (6) and (7) below. I have no cutoff-uniform Wilson estimate.

**CITED.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require a nontrivial theory for each compact simple group. The supremal gap is positive and finite. Local fields, short-distance agreement and reconstruction belong to that same theory. The problem is meaningful. The order and topology of perturbative agreement should be specified when claiming a construction.

The team's cmtev-skeleton-r1.md §§0–1 distinguishes S1a/S10 (full fields with further premises) from S1b/S9 (scalar hierarchy). For S1a fix one witness, refinement and physical upper scale before cutoffs. Use cofinally many periods and arbitrarily fine good meshes at each such period, with the selected coupling and $3\le D\le\min(r/a,P/a)$ at spacing $a$ and period $P$. Compare boxes at the **same** coupling. The conditional-law test below uses even $D$ as a sufficient subcase. No assertion that arbitrary successful sides are even. I have not replayed the construction results. The obstruction inventory §8 cautions against turning a failure of one local criterion into exclusion of a whole approach.

## 1. When one trial state rejects a box

**CHECKED given the positive rectangular transfer representation.** Set $Z_i$ equal to the partition function with the first $i$ periods doubled from $D$ to $2D$. For $0\le i<4$ let $T_i$ transfer in the next direction so $Z_i=\mathrm{Tr}\,T_i^D$ and $Z_{i+1}=\mathrm{Tr}\,T_i^{2D}$. Assume positivity and a nonzero trace-class $D$th power. For Wilson weights take probability Haar and the factor $\exp[-\beta(1-\mathrm{Re\,tr}(U_p)/2)]$ once per plaquette. The transfer input and continuum implications are CITED from the lane, S1a and S10–S12.

Put $\rho_i=T_i^D/Z_i$, $P_i=\mathrm{Tr}\rho_i^2$, $w_i=2^{3-i}$. Then
$$
\Phi=16\log Z_0-\log Z_4=\sum_{i=0}^3 w_i(-\log P_i). \tag{1}
$$
Each unweighted summand is $2\log Z_i-\log Z_{i+1}\ge0$. Use all eigenvalues with multiplicity. The transverse boxes differ.

**CHECKED · A test from [sector flips](../../../tools/sector-flips.md).** On one axis let $\lambda_0$ be its top eigenvalue and $r=\sum_{j>0}(\lambda_j/\lambda_0)^D$, counting all but one top vector. This box fails if
$$
r\ge \frac{1}{200w_i-3}. \tag{2}
$$
For $r\ge1$ the largest normalized weight is at most $1/2$, which bounds purity from above. For $0\le r\le1$,
$$1-P_i\ge\frac{2r}{(1+r)^2}$$
because the remaining squared weights sum to at most the square of their sum. This lower bound increases up to one. At $r=1/t$ for $t=200w_i-3$, $200w_i t>(t+1)^2$ since the difference is $t-1$. Use $-\log P_i\ge1-P_i$.

On the first axis one orthogonal sector with relative $D$-step weight at least $1/1597$ suffices. More generally $m$ orthonormal trial states orthogonal to a chosen top state, each with finite mean energy at most $b$ for $-\log(T_i/\lambda_0)$, give $r\ge m e^{-Db}$ by Jensen in their spectral measures and the trace bound. This is a falsifier for a proposed side. It does not exclude larger physical sides. In an electric sector first check orthogonality and the actual energy cost. The honeycomb paper supplies no such states for Wilson links.

## 2. A sufficient test on conditional loop laws

**CHECKED · Hand reduction inspired by [reciprocal exchange](../../../tools/apex-exchange.md) and [conditional replacement](../../../tools/conditional-residue-cover.md).** Suppress the axis index, let $D$ be even, and take the nonnegative real kernel $A(x,y)$ of $T^{D/2}/\sqrt{Z_i}$ on two opposite slices. This step needs pointwise nonnegativity as well as operator positivity. With Wilson's symmetric split the kernel is an integral of positive weights over the intervening slab and temporal links. Gauge averaging at both ends leaves it invariant under separate vertex gauge transformations. Integrate against probability Haar on slice links. At finite cutoff the weights are continuous and strictly positive.

Set $\nu(x)=\int A(x,y)^2dy$ and $q_x(y)=A(x,y)^2/\nu(x)$. The joint law $\nu(x)q_x(y)$ is the two-slice marginal. For independent $x,x'$ of density $\nu$,
$$
P_i=\mathbb E_{x,x'}\alpha(x,x')^2,\qquad
\alpha(x,x')=\int\sqrt{q_x(y)q_{x'}(y)}\,dy. \tag{3}
$$
Expand the square and use $AA^*=\rho_i$. In particular $1-P_i\le2\mathbb E(1-\alpha)$.

**A free elimination.** Choose a spanning tree of the spatial slice. Keep its links and replace every chord by the parallel transport around its rooted tree loop. For fixed tree links each replacement is left and right translation, preserving product Haar. Gauge invariance at $y$ makes the conditional density independent of the tree links in these coordinates. Thus their cost is zero. A connected periodic spatial graph with $V$ sites and $3V$ links still has $2V+1$ chords. The first loop law is a class function. After chord exposure one may no longer average each later orientation separately.

Order the chords. At step $j$ write $z$ for the common prefix, $p,q$ for the two next conditional densities given that prefix and $x,x'$ respectively, $p_{<},q_{<}$ for the prefix densities. Set $h=1-\int\sqrt{pq}$. The integral of $\sqrt{p_{<}q_{<}}$ decreases by exactly $\int\sqrt{p_{<}q_{<}}h$ when revealing this chord. Consequently
$$
\mathbb E(1-\alpha)=\sum_j\mathbb E\int\sqrt{p_{<}q_{<}}\,h\,dz. \tag{4}
$$
The weights are generally subprobabilities. Renormalizing each prefix without carrying its mass changes the expression.

**CHECKED · A local quantity to estimate.** Put $L=\log(q/p)$, $p_s=p^{1-s}q^s/\int p^{1-s}q^s$ and
$$
b_j=\int_0^1\tfrac12\min(s,1-s)\,\mathrm{Var}_{p_s}(L)\,ds. \tag{5}
$$
For $F(s)=\log\int p^{1-s}q^s$, differentiation gives $F''=\mathrm{Var}_{p_s}(L)$ and $F(0)=F(1)=0$. Integrating the two linear weights about $1/2$ gives $b_j=-F(1/2)$, so $h=1-e^{-b_j}\le\min(1,b_j)$. In particular $b_j\le(\mathrm{osc}\,L)^2/32$ by the variance bound on an interval. This is quadratic in a small response.

**ARGUED · Two ways to budget these costs.** Either of the following per axis suffices.

* **[Projected potentials](../../../tools/projected-potentials.md).** Define $(K_j V)(z)=\int\sqrt{pq}\,V(z,u)\,du$ with the fixed pair $x,x'$ implicit. Find prefix functions $V_j$ with $V_{\rm end}=0$ after the last reveal, $\mathbb E V_{\rm start}\le1/3002$, and
$$
\min(1,b_j)+K_j V_{j+1}\le V_j. \tag{6}
$$
Use $V_j$ before reveal $j$. Integrate against the prefix weights and telescope. To be useful the functions must come from accessible data such as a small projection with the inequality verified for all hidden shapes. Defining them by the true future costs would restate the difficulty.

* **[Opposite scale exponents](../../../tools/strip-shells.md).** On the disjoint union of stages give $(x,x',z,s,u)$ measure $d\nu(x)d\nu(x')\sqrt{p_{<}q_{<}}\,dz\,\frac12\min(s,1-s)\,ds\,p_s(u)du$, with $d\nu$ the law above. Let $R=L-\mathbb E_{p_s}L$. Thus $\|R\|_2^2=\sum_j\mathbb E\int\sqrt{p_{<}q_{<}}b_j\,dz$. Seek a finite signed decomposition $R=\sum_l R_l$ indexed by integer scale with
$$
\|R_l\|_1\le 2^{-l}a_l,\qquad \|R_l\|_\infty\le 2^l a_l,\qquad
\sum_l a_l^2\le1/9006. \tag{7}
$$
Use the same measure for both norms. Hölder in the better direction bounds each cross term by $2^{-|l-k|}a_la_k$. The row sum of this kernel is three. Thus $\|R\|_2^2\le3\sum_l a_l^2$. Equivalently, keep the sum $s$ of preceding $a$ values discounted by one half per step, filling gaps with zeros. For the next value $x$ use
$$
x^2+2sx+2((s+x)/2)^2\le 3x^2+2s^2.
$$
The slack is $3(s-x)^2/2$. The squares telescope and the loss has no factor counting scales.

**CHECKED conditional implication.** Either route gives $\mathbb E(1-\alpha)\le1/3002$, so $1-P_i\le1/1501$. Since $-\log P_i\le (1-P_i)/P_i\le1/1500$, summing weights $8+4+2+1$ proves the desired $1/100$ **if** one route holds on each required box. I have not proved (6) or (7) for Wilson data. A bound on a single scale or on a single scalar correlation cannot fill this premise.

## 3. A failed shortcut and the first Wilson test

**CHECKED · Matched counterexample to the inference from local smallness.** On each of $N$ independent loop coordinates use Haar probability and a real centered class function $f$ of norm one in $L^2$ and supremum at most two. On SU(2) take the fundamental trace (unit quaternions give twice the first coordinate of a uniform point on $S^3$). On U(1) take $\sqrt2\cos\theta$. For $a=1/(4\sqrt N)$ let the half-slab kernel be the tensor product of $1+a f(x)f(y)$, normalized in Hilbert–Schmidt norm. It is nonnegative and positive semidefinite, and strictly positive for $N>1$. On one coordinate the normalized conditional densities are
$$
q_x(y)=\frac{(1+a f(x)f(y))^2}{1+a^2 f(x)^2}.
$$
Their deviations from one vanish uniformly and each local cost in (5) is $O(1/N)$ as $N\to\infty$. The two eigenvalues before normalization on one coordinate are $1,a$. The entire purity satisfies
$$
-\log P=N\left[-\log\frac{1+a^4}{(1+a^2)^2}\right]\ge\frac{2N a^2}{(1+a^2)^2}\ge\frac{32}{289}>\frac1{100}.
$$
These are comparison kernels outside the Wilson family. They disprove the inference from vanishing local errors alone, even for nonabelian class functions. Independent conjugation averaging leaves the examples unchanged.

**ARGUED · First test on the specified action.** Place disjoint plaquette loops first in the chord order, using a tree that contains three edges of each. Compare conditional laws at separation $D/2$, first for one loop and then over a positive density of such prefixes. The marginal class-angle cost is a lower bound on $h$ by Cauchy on the angular fibers. A convenient small witness for any nonzero bounded real class function $g$ is
$$
h\ \ge\ \frac{(\mathbb E_p g-\mathbb E_q g)^2}{8\|g\|_\infty^2}.
$$
**CHECKED.** Factor $p-q=(\sqrt p-\sqrt q)(\sqrt p+\sqrt q)$ and use the squared norms $2h$ and $2+2\int\sqrt{pq}\le4$. Sum with the actual prefix weights. Exceeding $1/3002$ rules out this allocation on that axis. Exceeding $1/(100w_i)$ rules out that box by $1-P_i\ge\mathbb E(1-\alpha)$ and (1). Neither rejects all possible physical sides. For a positive route first retain the scalar part and bound the orientation-dependent conditional response after a second loop is fixed. It is there that relative noncommuting holonomies can enter. There is no such estimate here.

**Verification boundary.** [TraceTests.lean](../../../work/2026-12-22/b05/TraceTests.lean) and kernel output cover the integer budget implications, the sector threshold arithmetic, the matched floor arithmetic and the discounted-square identity, with propext, Classical.choice and Quot.sound. The real inequalities, transfer and probability arguments above are by hand or explicitly cited. No Wilson partition function was evaluated.
