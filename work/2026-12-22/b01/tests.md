# Yang–Mills tests

**ARGUED** Keep the [Jaffe–Witten question, pp. 5–6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). For each group the same nontrivial theory must carry the required local fields and the gap. A concrete alternative question is whether, on a dense set orthogonal to the vacuum in that phase, the quadratic form of $e^{-\tau H}$ is at most $q\|v\|^2$ for one physical $\tau>0$ and $0<q<1$. **CHECKED** by continuity and the spectral theorem this excludes spectrum below $-\log(q)/\tau$ on that complement. It still needs nonempty positive spectrum, the theory and the estimate.

**CITED** The team's `cmtev-skeleton-r1.md` §§0–1 distinguishes the scalar conclusion (S1b and S9) from one on the full registered fields (S1a and S10, conditional on the construction and transfer inputs). For S1a fix one construction and refinement and a physical upper side before taking cofinally many periods, then arbitrarily fine good meshes at each period, using their own common coupling on both boxes. S14 records a finite upper bound for a particular smaller cube on the scalar family. I have not imported that bound into the other family. The team's gap obstruction inventory §8 cautions that failure of a specific test can have much narrower scope than a rejection of an entire approach.

## A test using finitely many transfer eigenvalues

**CHECKED, conditional synthesis** of [auxiliary points](../../../tools/proof-points.md) and [protected modes](../../../tools/protected-modes.md). The two papers do not state the following criterion. It uses a shorter rectangle to control the discarded spectrum. All ordered eigenvalue lists below include multiplicities.

Fix one coupling. Suppose each rectangle used below admits a positive, nonzero transfer trace $Z(t,B)=\sum_i\lambda_i(B)^t$ in the direction of each doubling, finite for those lengths. Here $B$ denotes the other three sides, $\lambda_1\ge\lambda_2\ge\cdots\ge0$, and finite lists are padded by zeros. Write $F=\log Z$, $\Phi(L)=16F(L^4)-F((2L)^4)$ with powers inside box arguments denoting repeated sides. Let $L\ge3$ be integral and assume $\Phi(L)\le S$ for a finite $S\ge0$. Put
$$D=2L,\qquad M=8S+7/1500,\qquad k=\left\lceil6001 e^M/4\right\rceil.$$

For $j=0,1,2,3$ take $B_j$ with $j$ sides $2D$ and $3-j$ sides $D$. For the spectrum of that rectangle put $u_i=\lambda_i(B_j)^L$. **It suffices** that each of the four truncated inverse purities satisfies
$$d_{j,k}=\log\frac{(\sum_{i\le k}u_i^2)^2}{\sum_{i\le k}u_i^4}\le 1/3000.$$
Then $\Phi(D)\le1/100$. One simpler sufficient check per rectangle is $\sum_{2\le i\le k}(\lambda_i/\lambda_1)^D\le1/6000$, since the denominator retains the top term and $\log(1+x)\le x$.

**CHECKED derivation.** Let $X_j$ be the four-box with $j$ sides $2D$ and $4-j$ sides $D$, $j=0,\dots,4$. Write $d_j=2F(X_j)-F(X_{j+1})$ for $j<4$ and $a_j=2^{4+j}F(L^4)-F(X_j)$. Then
$$a_0=\Phi(L),\quad a_{j+1}=2a_j+d_j,\quad \Phi(D)=8d_0+4d_1+2d_2+d_3.$$
Inserting $(L,B_j)$ is the useful step. Every axis doubling has $Z(2t,B)\le Z(t,B)^2$ by positivity. Hence $F(L,B_j)\le 2^{3+j} F(L^4)$ and
$$\frac{(\sum u_i)^2}{\sum u_i^2}=\frac{Z(L,B_j)^2}{Z(D,B_j)}\le e^{a_j}.$$

Let $H=\sum_{i\le k}u_i$, $U=\sum_{i>k}u_i$, $m=u_k$, $T=\sum_{i>k}u_i^2$ and $B=\sum_i u_i^2$. Ordering gives $km\le H$, $T\le mU$, so
$$4kT\le4HU\le(H+U)^2\le e^{a_j}B.$$
The factor four is sharp in this algebraic inequality for $2k$ equal positive entries. Whenever $a_j\le M$, $t=T/B\le1/6001$. Keeping just the first $k$ terms in the fourth-power denominator gives
$$d_j\le d_{j,k}-2\log(1-t)\le d_{j,k}+2t/(1-t)\le1/1500.$$
There is no assumption on later $a_j$. In order, the preceding bounds give $a_j\le2^j S+(2^j-1)/1500\le M$ through $j=3$. The four weights add to 15, yielding the target.

**CHECKED by a different derivation.** Normalize $v_i=u_i/\sum u_i$. Any decreasing probability vector is a mixture of uniforms on initial segments of lengths $n$, with weights $n(v_n-v_{n+1})$. These are nonnegative, sum to one by telescoping ($nv_n\to0$ by summability), and give the correct mass at every index. Convexity of the squared norm on the discarded coordinates now gives $\sum_{i>k}v_i^2\le\sup_n (n-k)_+/n^2=1/(4k)$. The extremal length is $2k$.

**CHECKED cost example.** Even a symmetric rectangular trace can hide significant mass from a small head. For fixed $L$ and integer $m\ge2$ use $Z(V)=1+m^2m^{-V/(8L^4)}$ on volume $V$. This is one constant mode plus $m^2$ identical modes, with a positive transfer representation in every direction. Its small-cube bound is $S=16\log(1+m^{15/8})-\log 2=30\log m+O(1)$. At $D=2L$ the defect is $16\log 2-\log(1+m^{-30})$. Yet for all four rectangles, $d_{j,k}\le2(k-1)/m^2$ when $k\le m^2+1$. Thus a subexponential head in $S$ would eventually pass all four truncated tests in this example. This shows the need for exponential dependence **in this class of tests**, without claiming the exponent 8 is optimal.

**ARGUED limits.** The rank is independent of lattice spacing only with a common $S$. It can be enormous. In the notation of S14, use the smaller side $L=nL_{\rm block}^i$ with the construction's fixed $n$ and block factor $L_{\rm block}$ and cutoff index $i$. Success at the doubled side for infinitely many such indices would give S1b with fixed multiplier $2n$. An upper bound on the retained true eigenvalues relative to the top, including any unseen near-degeneracies, is still missing. Ritz values from trial vectors alone generally give the wrong direction.

## A sufficient test with one trial vector per rectangle

**CHECKED, conditional.** Here is a way to use the Gram calculation itself. Use the same $S,M$ and four rectangles. Replace the four truncated tests by the following form inequalities. Assume positive self-adjoint transfer operators $T_j$ with the traces above. Set
$$C=e^{M/2},\qquad \rho=1/(3001C).$$
On each rectangle choose a unit trial vector $w$ with $\alpha=\langle w,T_j^L w\rangle>0$ and write $P$ for the projection onto $w^\perp$. On that complement find a bounded self-adjoint $H\ge\delta I$ for some $\delta>0$ and a finite-column map $R$ into $w^\perp$ such that
$$\frac{PT_j^LP}{\alpha}\ \le\ \rho I-H+RR^*,\qquad R^*H^{-1}R\le I.$$
The first inequality is the missing infinite-dimensional estimate. For instance a claimed bound must hold on vectors orthogonal to both $w$ and the columns of $R$. Testing only the displayed small matrix cannot certify it.

**CHECKED.** The second inequality makes $H^{-1/2}R$ a contraction, so $RR^*\le H$. Every span of two leading eigenvectors meets $w^\perp$ nontrivially. On an intersection vector the Rayleigh quotient of $T_j^L$ is at least $u_2$ and at most $\rho\alpha$. Thus $u_2\le\rho u_1$ since $\alpha\le u_1$. The rank-one case already has $u_2=0$. This direction works even when $w$ is not an eigenvector.

Let $v^2=B=\sum_i u_i^2$, $U_*=\sum_i u_i$ and $E=\sum_{i\ge2}u_i^2$. At a step with $a_j\le M$ the shorter rectangle gives $U_*\le Cv$. Consequently
$$E\le u_2 U_*\le\rho u_1 U_*\le\rho C B=B/3001,\qquad
d_j\le 2\log\frac{B}{B-E}\le\frac{2E}{B-E}\le\frac1{1500}.$$
The same four-step argument applies. The shorter rectangle prevents a small operator norm on the complement from being overwhelmed by multiplicity.

**ARGUED cost and comparison.** Even with the exact vacuum, this asks for $L\log(\lambda_1/\lambda_2)\ge 4S+7/3000+\log 3001$ on each rectangle when $\lambda_2>0$. Two orthogonal vectors whose entire span beats $\rho$ times the true top disprove this test immediately. In particular this test can be much harder than the pressure target. The team's `gap-purity-crux-card.md` §1 uses a neutral trace at time $\lfloor n/512\rfloor$ on one cube. The calculation here uses full traces on four spatial boxes at time $D$, with a shorter time $D/2$ to control multiplicity. There is no identification of the two criteria. Every implication above also holds for positive compact U(1) transfers with the same inputs. The needed distinction must enter the bounds on the modes or forms. These reductions give no such bounds for Wilson SU(2).

## A falsifier for interpolation in the coupling

**CHECKED.** Even every intermediate coupling together with rectangular symmetry, positive transfer, a simple leading eigenvalue at finite coupling, a bounded action per unit volume, log convexity and a finite anchor can fail to give a small defect. For integer four-volume $V$ and $\beta\ge0$ put
$$a=(1+e^{-12\beta})/2,\quad b=(1-e^{-12\beta})/2,\quad Z_\beta(V)=a^V+b^V.$$
For $V=tA$ the two transfer eigenvalues are $a^A,b^A$. Expanding the powers gives $2^{1-V}\sum_{j\ {\rm even}}\binom Vj e^{-12\beta j}$, a probability Laplace transform at $\beta=0$ with energies between zero and $12V$. Thus all pairwise convexity and tangent inequalities for its log are consistent, however many auxiliary couplings are inserted. For $r=b/a$ and $x=r^V$,
$$\Phi=16\log(1+x)-\log(1+x^{16})\le15\log 2$$
by convexity of the sixteenth power. Yet $1-x\le V(1-r)\le2Ve^{-12\beta}$. On the S13 slope $\beta/\log D\to11/(3\pi^2)>1/3$, $V=D^4$, this tends to zero. The same holds uniformly for sides bounded by a fixed multiple of that $D$. Thus $\Phi\to15\log 2$. Already two retained modes fail the test for small log inverse purity. Their half-time ratio tends to one, ruling out the compression test as well.

**ARGUED.** This artificial system tests only the listed hypotheses. It does not model SU(2) or disprove the desired Wilson estimate. Any useful extra interpolation constraint must see more structure. A candidate should first reject these two sectors and then show where weak compact U(1) ceases to satisfy its hypotheses.

## Scope

**CHECKED in Lean 4.33.1.** [Pressure.lean](../../../work/2026-12-22/b01/Pressure.lean) proves the ordered-ring tail inequality, omitted-mass budget, one-step arithmetic, four-step implication and the power bound for two sectors. Receipt. [Compression.lean](../../../work/2026-12-22/b01/Compression.lean) checks the excited-mass budget and the resulting arithmetic for the one-vector test. Receipt. The logarithms, operator and trace arguments, limits and application to the library are hand arguments. [Farey.lean](../../../work/2026-12-22/b01/Farey.lean) independently proves the general integer exclusion from the two endpoint inequalities in Lemma 8 of [2612.33466](https://arxiv.org/pdf/2612.33466v1#page=7). Receipt. The axiom reports list only propositional extensionality, classical choice and quotient soundness. No external formalization or paper-supplied code was executed.
