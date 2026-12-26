# Detecting a gap violation with spatial translates

**ARGUED · choice of question.** Can gauge constraints and locality confine the positive part of a time-shifted correlation matrix to $o(N)$ directions among $N$ spatial translates? The cutoff must already be removed at every fixed $N$. A bound of that kind would suffice for the direct gap test S1f on one full phase. The missing input is a bound of this kind for interacting fields. No such bound is obtained here.

**CITED · scope.** [Jaffe and Witten, §4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require existence as well as a positive gap for each compact simple group. I see no defect in that target. I take SU(2) first because the supplied record specifies observables, limits and spectral tests there. This note concerns only the gap of a specified reconstruction. The local draft *cmtev-skeleton-r1*, S1a, S1f and S10, is a statement of proposed interfaces. I have not certified its cited reconstruction or its pressure-to-gap implication.

**ARGUED · origin.** [Common supports and compact errors](../../../tools/support-return.md) suggested testing many translates of one vector. [Compensated rank defect](../../../tools/projected-rank-defect.md) suggested counting actual surviving directions after projection. The translation argument, choice of matrices and estimates below are my adaptation. Neither paper studies these matrices. No topological exact sequence for Wilson states is assumed.

## A conditional equivalence

**CHECKED by hand.** Fix a strongly continuous unitary representation of the proper orthochronous Poincaré group in a single phase. Assume the joint translation spectrum lies in the closed forward cone, the translation-invariant vectors are exactly the span of the unit vacuum $\Omega$, and $\mathcal H_0=\Omega^\perp\ne0$. Use $H$ for the time generator and $U$ for a spatial translation by a fixed physical distance $h>0$ along the first axis. Fix $\tau>0$, $0<q<1$, $T=e^{-\tau H}$. Let $\mathcal D$ be a dense **linear** subspace of $\mathcal H_0$, for example the span of centered full-field words if totality is established.

For $v\in\mathcal D$ and $0\le i,j<N$ form

$$
G_{ij}=\langle U^i v,U^j v\rangle,\qquad
B_{ij}=\langle U^i v,(T-qI)U^j v\rangle .
$$

Let $r_N(v,\eta)$ count eigenvalues of $B$ strictly greater than $\eta$, with multiplicity in the ordinary Euclidean coefficient space. Then

$$
 H|_{\mathcal H_0}\ge -\tau^{-1}\log q
 \quad\Longleftrightarrow\quad
 \forall v\in\mathcal D,\ \forall\eta>0,\ 
 \liminf_{N\to\infty} r_N(v,\eta)/N=0 .
$$

One fixed $h$ suffices. The subsequence may depend on $v,\eta$. Only a sequence of thresholds tending to zero is needed. Testing a list of generators without their linear combinations can miss violations.

### Why the spatial spectrum has density without a gap

**CHECKED by hand.** Let $E$ be the joint spectral measure of translations. For a Lebesgue-null Borel set $S\subset\mathbb R$ put $P=E\{p\ne0:p_1\in S\}$. Integrate $\|P\,V(t)v\|^2$ for boosts $V(t)$ along axis one over $[-1,1]$. Covariance of $E$ follows from covariance of translations and uniqueness of the spectral resolution. Tonelli turns the integral into an average over nonzero forward momenta of the time spent by

$$
t\mapsto p_1\cosh t\ \pm\ p_0\sinh t
$$

in $S$. Its derivative has magnitude at least $p_0 e^{-|t|}>0$ there. The inverse on this interval is Lipschitz for each such $p$, so that time is zero. Strong continuity gives $\|Pv\|=0$ at zero rapidity. The remaining atom at the origin is excluded on $\mathcal H_0$ by hypothesis. Pushing $p_1$ to $hp_1\bmod 2\pi$ preserves absolute continuity by countably many affine branches. Write $f_v\in L^1_+$ for the resulting density with respect to normalized circle measure $dm$. Its integral is $\|v\|^2$. This also proves $U^j\to0$ weakly there by Fourier decay and polarization.

### Clipping pays for every exceptional direction

**CHECKED by hand.** Write $d=\langle v,(T-qI)v\rangle$. Commutation gives $\operatorname{tr} B=Nd$ and $B\le G$ since $T\le I$. The spatial spectral formula represents $G$ as the integral of $zz^*$ against $f_v\,dm$, with $z_j=e^{-ij\theta}$ in the convention linear in the second argument. Clip the density at any $M>0$. The clipped Gram matrix is $\le M I$ by orthogonality of exponentials. Its positive remainder $R$ has trace $N\int(f_v-M)_+\,dm$. Compress $B$ to its $r_N$ exceptional eigendirections and their complement. On the former use $M I+R$, on the latter use $\eta I$. Thus

$$
 d\le \eta+M\,\frac{r_N(v,\eta)}N+\int(f_v-M)_+\,dm .
$$

If $d>0$, set $\eta=d/4$ and choose a finite $M$ with tail at most $d/4$. Then $r_N/N\ge d/(2M)$ **for every $N$**. This contradicts the right side of the equivalence. Density and boundedness extend $T\le qI$ to the entire centered space. Spectral calculus gives the claimed gap. Conversely the gap forces $B\le0$ at every $N$. No bound on the essential supremum of $f_v$ and no uniform choice of $M$ across different vectors are needed.

## What a lattice calculation would have to deliver

**CHECKED · sufficient transfer step.** For each fixed array require entrywise convergence of both centered forms in the same phase, first along the selected meshes and then in volume, including the equal-time entries. At fixed $N$ entrywise errors at most $\epsilon/N$ cost at most $\epsilon$ in operator norm. If for each $v,\eta$ along arbitrarily large $N$ the approximating $B$ is $\le\eta I$ on a subspace of codimension $k_N=o(N)$ at all sufficiently late stages of those limits, the limit has at most $k_N$ eigenvalues above $2\eta$. Indeed any larger strict spectral subspace intersects every such good subspace nontrivially and survives small perturbations. No convergence of the good subspaces is needed. A finite-rank error costs at most its rank by intersecting with its kernel.

**ARGUED · first experiment.** Seek a representation $B\le\eta I+F_N+E_N$ on this one-dimensional array, with $F_N,E_N$ Hermitian and $\operatorname{rank}F_N=o(N)$. Identify the actual image of terms crossing the two ends. A boundary with finitely many labels and $N$ independent internal states is a failure. The estimate must cover all centered combinations in the chosen phase. Convergence of a mixed trace alone would leave the phase identification open. Uniformity of $\tau,q$ is essential.

**CHECKED · enough control on the remainder.** In the [two-norm recursion](../../../tools/two-norm-tree.md) take $L=N,r=2$ and require its root to dominate the list of column norms $\|E_N e_j\|$. With tree parameters $A,B_{\rm tree},K,c,d,S$ defined there, the sum of the trace norms of the individual rank-one columns gives

$$
 \|E_N\|_{\rm tr}\le\sum_j\|E_N e_j\|
 \le\sqrt N\big(A/(1-c)+c^d K\big)+S B_{\rm tree}.
$$

Consequently

$$
r_N(v,2\eta)\le \operatorname{rank}F_N+
\eta^{-1}\big[\sqrt N\big(A/(1-c)+c^dK\big)+S B_{\rm tree}\big].
$$

Indeed intersect the kernel of $F_N$ with the spectral subspace of $E_N$ at most $\eta$. Its codimension is bounded by the right side. It suffices that the bracket be $o(N)$. A possible first obstruction is loss of disjointness at the first integration. For $n$ children of one group with coefficients $1/m$, repeated on every column, the worst recombination factor is $n/m$ instead of $\sqrt n/m$. A fixed nonzero translation-invariant diagonal in the remainder already forces a linear column sum. The decomposition needs to account for the bulk before applying this estimate. No such construction is known from this scan.

**CHECKED · ways to kill it.**

- Without the vacuum assumption another invariant unit vector gives $B=(1-q)\mathbf 1\mathbf 1^*$ of rank one with $d>0$. Repeating shifts around a fixed finite torus likewise bounds the rank by the period. Taking $N$ first can give a false pass.
- For the massless multiplication model $H=|p|$, $U=e^{ihp_1}$ on $L^2(\mathbb R^3)$, take a nonzero packet supported in $0<|p|<-\tau^{-1}\log q$. Then $d>0$. Every nonzero finite trigonometric polynomial of $hp_1$ is nonzero almost everywhere, hence $B$ is positive definite. Clipping gives positive density even above some fixed positive threshold. This is a control for a massless mode, not a theorem about compact lattice U(1).

## Why keep the pressure question separate

**CHECKED · trace algebra given positive rectangular transfer.** At one coupling let $Z_i$ be the rectangular partition function with $i$ sides doubled, $i=0,\ldots,4$. If positive transfer in the next direction gives $Z_i=\operatorname{tr} A_i$, $Z_{i+1}=\operatorname{tr} A_i^2$ for a nonzero positive trace-class $A_i$, then

$$
16\log Z_0-\log Z_4=\sum_{i=0}^3 2^{3-i}
\log\frac{(\operatorname{tr} A_i)^2}{\operatorname{tr} A_i^2}.
$$

Each term is nonnegative by summing nonnegative eigenvalues. Normalize each $A_i$ to top eigenvalue one and write $s_i$ for the sum of all remaining eigenvalues with multiplicities. Each logarithm is at most $2\log(1+s_i)\le2s_i$. Thus $s_i\le1/3000$ on all four rectangles suffices since the coefficients sum to 15. For a single direction take $A=\operatorname{diag}(1,1/n,\ldots,1/n)$ with $n$ excited slots. The excited operator norm tends to zero, yet the ratio is $4n/(n+1)\ge2$. A contraction estimate alone cannot furnish the pressure bound. This example tests an inference, not a family of Wilson tori.

**CITED · original target.** In S1a fix one full-field witness and refinement, then a fixed physical upper length $r>0$. For cofinally many refined periods $P$, at each on arbitrarily fine good meshes $a$, require an integer $3\le D\le\min(r/a,P/a)$ with the stated pressure defect at most $1/100$. Use that family's same positive coupling on both untwisted tori, Haar probability per link and one Wilson factor per plaquette. Leading asymptotics for the coupling alone do not specify these meshes. The pressure inequality and the needed spectral inputs remain open here.

**CHECKED · formal scope.** In [Checks.lean](Checks.lean), `traceCap` sums scalar inequalities in a chosen eigenbasis. `positiveFraction` proves the final rank charge bound after both quarter-trace estimates. The spectral representation, boost argument, Gram clipping and transfer limits above are hand arguments. The kernel check does not establish any hypothesis about a gauge theory.
