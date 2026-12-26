# A Wilson pressure test using opposite slices

**ARGUED · Recommendation.** Try to bound the change of the *conditional* law of the opposite slice when the first slice changes. Measure it by a bounded overlap. One can discard costly exceptional data in probability and decompose the error into nonnegative contributions at successive resolutions. The hard question is uniform control of their sum. There is no estimate here establishing that control at weak coupling.

**Provenance.** The [cut comparison](../../../tools/cross-cut.md), [annular kernels](../../../tools/kernel-stability.md), [fourth variation](../../../tools/commutator-twist.md) and [stiffness deficit](../../../tools/augmented-current.md) suggested the calculations below. **CHECKED** denotes my derivations for finite volumes. **ARGUED** denotes proposals. The cited manuscripts do not assert the Wilson conclusions. The [pressure](../../../work/openai/b03/Wilson.lean) and [response](../../../work/openai/b03/Response.lean) Lean files check specified algebraic steps only.

## Which statement matters

**CITED.** [Jaffe and Witten, p. 6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) require existence of a nontrivial theory on \(\mathbb R^4\) with the specified field and short-distance properties and a positive spectral gap for each compact simple group. The gap concerns the spectrum above the vacuum. It does not demand an isolated first particle.

**ARGUED.** Keep this target. A useful intermediate goal is a common physical rate \(\Delta>0\) on a total family of vacuum-subtracted field states in one identified vacuum phase. After reconstruction with simple vacuum, if \(\langle v,e^{-tH}v\rangle\le C_v e^{-\Delta t}\) at arbitrarily large times for each such \(v\), its positive spectral measure gives zero mass to \([0,\Delta-\eta]\) for every \(0<\eta<\Delta\). The corresponding projections vanish by density on the vacuum complement. A single scalar spectral measure need not see all states. Establishing the field domain, existence, nontriviality, continuum limit and group range remains separate work.

**CITED · Team record.** The supplied CMTEV skeleton S1a, S1b, S1f, S9–S10 and S12, and the obstruction inventory distinguish the pressure route from those obligations. For the S1a use, keep one physical upper size \(r\) fixed before the cofinal periods and arbitrarily fine admissible meshes. The witness side in lattice units must fit both \(r/a_N\) and the period-size constraint \(X_{NP}\) at those meshes. Use the prescribed coupling on both boxes. The separate \(D=rL^k\) scalar route on infinitely many depths is narrower in what it certifies. This note does not replay the team's propagation or reconstruction arguments.

## Two exact representations

**CHECKED · Geometry.** Use normalized Haar on one link per unoriented bond. Give each geometric plaquette one factor \(\exp[\beta(q(U_p)-1)]\), \(q(u)=\operatorname{ReTr}(u)/2\). Use the full positive integral \(Z\), no division by a sector or by an extra vacuum factor. Let \(F_i\) be the log partition function with the first \(i\) of four periods doubled from \(D\ge3\). Set \(p_i=2F_i-F_{i+1}\) for \(0\le i<4\). Then
\[
 \Phi(D)=16F_0-F_4=8p_0+4p_1+2p_2+p_3 .
\]
The time axis in term \(i\) is axis \(i+1\). Keep the *other three periods* fixed throughout that term.

### Interpolate two seams

**CHECKED.** Take two copies of time circumference \(D\) with the given transverse periods. Join the sheets straight, or exchange them at one interval so time goes around a single \(2D\) cycle. In both graphs mark that interval and another \(\lfloor D/2\rfloor\) steps away. Let \(A,B\) be the sums of the full exponents of time-like plaquettes across those intervals, each sum including both copies. Give the whole system exponent \(H+sA+tB\), with \(H\) all other terms. Write \(+\) for straight and \(\times\) for exchanged.

Deleting either interval's plaquettes leaves both partition integrals equal, for every value of the other parameter. Each now unused time link occurs only in plaquettes across its own interval, and integrates to one. Interchanging the sheet labels between cuts moves any remaining exchange to the deleted interval. All spatial plaquettes are preserved. Bounded differentiation of the two log integrals and cancellation on both axes give
\[
 p_i=\int_0^1\!\!\int_0^1
 \left(\operatorname{Cov}_{+,s,t}(A,B)-
       \operatorname{Cov}_{\times,s,t}(A,B)\right)\,ds\,dt .
\]
This is a signed comparison at one \(\beta\). Taking absolute values of all pairs first can cost \(D^6\) even before the factors of \(\beta\). Decay only at \(s=t=1\) does not bound the integral.

### Exchange opposite slices

**CHECKED.** Now take \(D=2h\). A slice \(x\) consists of all spatial links with product Haar \(dx\). Construct the one-step kernel \(T(x,y)\) by splitting the spatial exponents in half between its endpoints and integrating the time links in that interval. Reversing them and using inversion invariance gives a symmetric strictly positive continuous kernel. Write \(K=T^h\), where powers mean composition. Splitting the circle twice and four times gives
\[
 e^{F_i}=\int K(x,y)^2\,dx\,dy,\qquad
 e^{F_{i+1}}=\|KK^*\|_{\rm HS}^2 .
\]
No claim of positivity as an operator is needed for the one-step kernel. Set \(f=K/\|K\|_{\rm HS}\). The joint law \(\mu\) of opposite slices has density \(f^2\). Take two independent pairs with law \(P=\mu\otimes\mu\) and exchange their second members to get \(Q\). With affinity \(A(P,Q)=\int\sqrt{dP\,dQ}\) and loss \(\ell_i=1-A(P,Q)\),
\[
 e^{-p_i}=A(P,Q)=\|ff^*\|_{\rm HS}^2,\qquad
 \ell_i=\tfrac12\int\big[f(x,y)f(x',y')-f(x,y')f(x',y)\big]^2 .
\]
The integral is over all four Haar slices. In particular \(0\le\ell_i<1\), \(p_i\ge0\). A factor depending on a single slice does not by itself produce a nonzero minor. Separate gauge rotations on the slices preserve \(K\) by a change of the intermediate and time links. Thus all the information in this calculation is carried by slice gauge orbits.

**CHECKED · Direct target.** It suffices on each of these **four** rectangles that
\[
 \boxed{\ell_i\le 1/1501.}
\]
Indeed \(p_i=-\log(1-\ell_i)\le\ell_i/(1-\ell_i)\le1/1500\), and the weights sum to 15. A necessary test is \(\ell_i\le1-e^{-1/(100\,2^{3-i})}\), since the other terms are nonnegative. Even \(D\) is a choice for this test only. The seam identity works also for odd \(D\).

## Where a uniform bound could come from

### A test that can fail at finite resolution

**CHECKED.** Write \(\nu\) for the first-slice marginal and \(k_x(y)\) for the conditional density of the second given the first. For independent \(x,x'\sim\nu\), put \(a(x,x')=\int\sqrt{k_x k_{x'}}\,dy\). Integrating the two second slices independently gives
\[
 \ell_i=E_{\nu\otimes\nu}(1-a^2).
\]
Thus any exceptional set of first-slice pairs costs at most its probability. For a real second-slice test \(|B|\le1\), Cauchy–Schwarz on the difference and sum of square roots gives
\[
 \operatorname{Var}_{\nu}(E[B(Y)\mid X])\le 2\ell_i .
\]
Indeed the difference of the two conditional means has magnitude at most \(2\sqrt{1-a^2}\). One bounded gauge-invariant test with too large a conditional variance rules out the proposed bound. A few small variances do not prove it.

Use nested finite partitions of the second slice generating its Borel sets, starting from the trivial one. Equivalently use a generating set on the orbit space. For a cell \(v\) at level \(j\) put \(p_v=k_x(v),q_v=k_{x'}(v)\) for its probabilities, and \(a_j=\sum_v\sqrt{p_v q_v}\). Let \(b_v\) be the affinity of the two conditional distributions on its children. Terms with zero weight can be omitted. Then
\[
 a_j-a_{j+1}=\sum_v\sqrt{p_v q_v}(1-b_v),\qquad
 \ell_i=\sum_{j\ge0} E\left[(a_j+a_{j+1})\sum_v\sqrt{p_vq_v}(1-b_v)\right].
\]
This is exact. The affinities decrease to \(a\) by convergence of conditional expectations of the densities in \(L^1\) and of their square roots in \(L^2\). Telescope the squares from \(a_0=1\). Each partial sum is a lower bound. The weights are actual pair probabilities under a geometric mean. No uniform estimate at every boundary value is necessary.

**ARGUED · First trial.** Resolve bounded coarse holonomies on one face, then include the unresolved data until the partitions generate, including noncontractible loops. If the sum up to level \(J-1\) is \(b\) and contributions at \(J+n\) are at most \(C2^{-\alpha n}\), uniformly on the chosen meshes with \(\alpha>0\), test \(b+C/(1-2^{-\alpha})\le1/1501\). A bound per fine link must include the number of links. The first few levels can disprove a proposed budget. They cannot certify its tail. The [observation trace estimate](../../../tools/observation-rank.md) is a candidate for bounding the tail when a Gaussian comparison with a uniform margin is available.

### A nonabelian fourth derivative with a definite sign after averaging

**CHECKED.** On one spatial link of \(X\), left multiply by
\(C(s,t)=e^{s u}e^{t v}e^{-s u}e^{-t v}\), for perpendicular unit imaginary quaternions \(u,v\). Set \(w=uv\), so \([u,v]=2w\). Write \(D_w\) for left differentiation in direction \(w\). For every fixed \(x\),
\[
 -E_{Y\mid x}\left[\left.\partial_s^2\partial_t^2\log k_{C(s,t)x}(Y)\right|_{0,0}\right]
       = 8 E_{Y\mid x}[(D_w\log k_x(Y))^2].
\]
Indeed \(k_{C(s,t)x}/k_x=1+2st\,D_w\log k_x+\cdots\). Every nonconstant monomial contains both variables, and every nonconstant Taylor coefficient has conditional mean zero by normalization. In \(-\log(1+z)\) only the square contributes in mean at bidegree \((2,2)\). Its coefficient is half the squared leading term, multiplied by \(2!2!\) upon differentiation. Smoothness and strict positivity on a compact space justify this at each finite size. This identity is a direct use of the bracket, independent of a ferromagnetic sign at a fixed exterior.

Choose the three cyclic pairs of quaternion axes on each spatial link. Denote by \(J\) the sum of those negative fourth derivatives averaged over the actual joint law. In the bi-invariant metric with these directions orthonormal, \(J=8E_\mu\|\nabla_X\log k_X(Y)\|^2\). If the marginal \(\nu\) has Poincaré constant \(C_\nu\) for this gradient, even just on invariant functions, then
\[
 \ell_i\le 2E(1-a)
 = 2\int\operatorname{Var}_\nu\sqrt{k_X(y)}\,dy
 \le \frac{C_\nu}{2}E_\mu\|\nabla_X\log k_X(Y)\|^2
 =\frac{C_\nu J}{16}.
\]
For the middle equality, integrate the second moment to get 1 and the squared mean to get \(E a\). Differentiating the square root costs the factor \(1/4\). Individual link variations need not be gauge transformations of a vertex. In U(1) the commutators are identically one and cannot span even one tangent direction. The coercive step using three bracket directions would be false there.

**CHECKED · What to estimate.** Write \(S\) for the gradient in \(x\) of the whole Wilson exponent with other links held fixed. Then
\[
 \nabla_X\log k_X(Y)=E[S\mid X,Y]-E[S\mid X].
\]
Differentiate the two marginal integrals. All purely first-slice action terms cancel before squaring. The remaining target measures how much observing the opposite slice changes the prediction of the boundary force. Estimating the two terms separately includes the ultraviolet noise we want to remove.

**ARGUED.** One sufficient target is \(C_\nu J\le16/1501\) for each rectangle. This may be stronger than necessary. A global Poincaré constant for an interacting face can itself be difficult or circular. Try the conditional score in a fixed number of blocked modes first, retaining the omitted conditional losses in the exact resolution sum. A successful bound for the resolved variables alone gives only a partial test. Reject any proof using a pure-gauge direction as a physical fluctuation or spending an uncontrolled inverse gap. The bracket identity supplies a representation, not dynamical smallness.

### A sign test on just four bonds

**CHECKED · Counterexample to a pointwise sign.** Hold the lower and upper spatial backgrounds \(X_{ab},Y_{ab}\) fixed. A Wilson time interval has transverse variables \(U_a\) and factors
\(\exp[\beta q(U_a Y_{ab}U_b^{-1}X_{ab}^{-1})]\), up to constants. These are four-component spin interactions with transport on both sides. For left rotations preserving the lower transport, a parallel generator at a root must commute with all its lower holonomies. Two noncommuting SU(2) holonomies can leave only the center. The zero-background spin symmetry is then unavailable.

Keep only the four bonds of one square. Take the upper holonomy \(\sigma I,\ \sigma=\pm1\), and lower holonomy \(g\). Integrate the four \(U\)'s with probability Haar. Tree changes of frame on the two faces leave only the closing holonomies. Centrality of the upper one converts it to a sign on that last bond. Up to a \(g\)-independent constant the result is
\[
 Z_\sigma(g)=(W*W*W*W)(\sigma g),\qquad W(u)=e^{\beta q(u)} .
\]
Indeed three consecutive relative spins integrate as independent Haar increments and the fourth closes their product. Define \(B=W*W\). In unit-quaternion coordinates
\[
 B(u)=F(q(u)),\qquad F(r)=\int_{S^3}\exp\{\beta\sqrt{2+2r}\,z_0\}\,dz .
\]
Here \(dz\) is probability measure. This follows by combining the two linear functions in the exponent. The even power series in the square root has positive coefficients as a series in \(2+2r\), so \(F'(r)>0\) for \(-1\le r\le1\) and \(\beta>0\).

For a unit imaginary quaternion \(w\), the first derivative at \(t=0\) vanishes by symmetry. In \(\int B(u)B(\sigma e^{-tw}u)\,du\), integrate one derivative by parts against Haar. This gives
\[
 H_\sigma=-\left.\frac{d^2}{dt^2}\log Z_\sigma(e^{tw})\right|_{0}
 =\frac{\sigma\int F'(q(u))F'(\sigma q(u)) q(wu)^2\,du}
        {\int F(q(u))F(\sigma q(u))\,du} .
\]
In particular \(H_+>0>H_-\) at **every** positive coupling. For the commutator above \(q(C)=1-2\sin^2 s\sin^2 t\), obtained by taking the quaternion inner product of \(e^{su}e^{tv}\) and \(e^{tv}e^{su}\). Hence \(-\partial_s^2\partial_t^2\log Z_\sigma(C)|_{0,0}=8H_\sigma\). A small-coupling check uses \(E z_0^2=1/4\), giving \(F'=\beta^2/4+O(\beta^4)\) and \(H_\sigma=\sigma\beta^4/64+O(\beta^6)\).

This rules out a universal favorable sign for the isolated fixed-background square. It does not rule out the preceding normalized conditional identity, a one-sided Hessian envelope or a typical-data argument. The square has four retained bonds. It is not a calculation of the full weak-coupling torus.

## An alternative threshold and its geometric cost

**CHECKED.** One can trade accuracy for aspect ratio. For a target cube of side \(12D\), take time length \(D\) even on each of four shorter tori. The transverse lengths must **already** be \(24D\) on \(i\) axes and \(12D\) on the other \(3-i\). Suppose on each of these short tori
\[
 A(P,Q)\ge5/9 .
\]
Let \(\lambda_j\) be the eigenvalues of \(ff^*\) in decreasing order. These are nonnegative, sum to one and satisfy \(q_*=\sum_j\lambda_j^2=A(P,Q)\). For \(a=\lambda_1\), \(q_*\le a\) and \(q_*\le a^2+(1-a)^2\). Thus \(a\ge2/3\). In particular the first excited and higher weights relative to the leading weight sum to at most \(1/2\). For \(z_j=\lambda_j/a,\ j>1\),
\[
 y=\sum_{j>1}z_j^{12}\le 2^{-12}.
\]
Every term is nonnegative, so the finite partial bounds pass to the limit. Repeating the time operator twelve times raises its eigenvalues to that power while preserving the transverse torus. The desired rectangular pressure is
\[
 2\log(1+y)-\log\!\left(1+\sum_{j>1} z_j^{24}\right)\le2y .
\]
Consequently \(\Phi(12D)\le30/4096<1/100\). A physical size and periods for this *larger* box must be available. This test can be harder than the direct test because its base tori are so wide. An overlap on four short cubes gives no such implication.

**CHECKED · Product tests.** For any probability densities \(\alpha,\gamma\) on individual slices the overlap \(B=\int f(x,y)\sqrt{\alpha(x)\gamma(y)}\,dx\,dy\) satisfies \(B^2\le a\) by the operator norm. Thus \(B^2\ge2/3\) also suffices for the twelve-step test. With the marginals as factors, Jensen gives \(B\ge e^{-I(X;Y)/2}\) for mutual information \(I\) in nats. Thus \(I\le\log(3/2)\) suffices there and \(p_i\le2I\) on the original rectangle. The converse need not hold. A discrete diagonal law with one atom of mass \(1-\epsilon\) and \(M\) atoms of mass \(\epsilon/M\) has overlap after exchange \((1-\epsilon)^2+\epsilon^2/M\), but information equal to binary entropy plus \(\epsilon\log M\). Bounded overlap losses avoid this tail penalty.

**CHECKED · Massless control.** A single free oscillator of frequency \(2\pi/(12D)\) with geometric thermal weights \((1-r)r^j,\ r=e^{-\pi/6}\) has largest weight \(1-r<1/2\). Here \(\pi/6<2/3\le\log 2\) by convexity of \(1/t\) on \([1,2]\). Even that mode fails the wide-torus threshold. This is a massless free-mode diagnostic only. It does not establish the weak compact U(1) phase.

## Verification boundary

**CHECKED.** [Wilson.lean](Wilson.lean) uses Lean 4.33.1 and Init. The successful log prints the axiom dependencies. It checks the rectangle telescoping, minor square, direct logarithm-bound arithmetic given its scalar inequality, spectral threshold and odds from their scalar hypotheses, contraction of every nonnegative finite list of tail powers, and final pressure arithmetic. The first attempt hit the deterministic memory cap with a broader import. No theorem from that attempt is used.

**CHECKED.** [Response.lean](Response.lean) checks the real and bracket components of the quaternion product, the finite normalized average of the fourth-order expression given the Taylor coefficients, its sign, the finite affinity telescope, and the constant in the sufficient test. See its axiom report. Both successful runs used a single thread with a 640 MB Lean limit. Only propext, Classical.choice and Quot.sound appear in those reports.

Haar integration, conditional laws, the Poincaré step, the spectral representation, infinite sums, logarithmic inequalities and the source manuscripts were not formalized. No cutoff-uniform estimate on \(\ell_i\), \(C_\nu J\) or the seam covariances was obtained.
