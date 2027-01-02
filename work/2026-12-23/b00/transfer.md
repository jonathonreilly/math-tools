# Three tests for the periodic four-dimensional Wilson lattice

**Scope.** ARGUED. I would keep the full-field target in [Jaffe–Witten §4, p. 6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). The short version in the brief suppresses the field content, ultraviolet requirements and nonempty positive spectrum. I see no contradiction in the stated goal. The next useful question is whether a variance gain survives on the boundary after bulk terms cancel. The same phase must supply the fields and the gap. The lane's skeleton §0 and S1 distinguish a full trace entrance from a seed for a scalar cyclic subspace. I have not checked either reconstruction or the assertion about the current reach of strong coupling.

## 1. A nonabelian response that survives the Gauss projection

[Goel §§2.3–2.4](../../../tools/ordered-ward-pair.md) suggests applying both derivatives before estimating any factor. The following is my test, outside the paper. CHECKED below means a hand derivation except for the explicitly identified kernel step.

### Setup and result

On the periodic hypercubic lattice of integer side $D\ge3$, put unit quaternions on positively oriented links, inverse on reversal, product Haar probability as reference. The action is $H=\beta\sum_p(1-\operatorname{Re}P_p)$ for geometric plaquettes counted once, $\beta>0$. Write $P_x=(w_x,p_x)$ for the positively oriented 12 plaquette based at $x$, traversing the outgoing 1-link first and the reversed outgoing 2-link last. Use the unit vector $n_x$ along the imaginary part of the 34 plaquette at that vertex. This prescription is conjugation equivariant. Set $n_x=0$ on the null set where the direction is undefined. Indeed a single link with all others fixed gives an absolutely continuous plaquette law. No derivative below touches a 3- or 4-link.

For real weights $a_x$ define $F_a(t)$ as minus the log partition function after replacing each $w_x$ for the 12 faces by $\operatorname{Re}(\exp(t a_x n_x)P_x)$. This is a configuration-dependent gauge-invariant test. Denote $m=Ew_x$ and $J_x=\beta n_x\cdot p_x$. Translation and lattice rotation give the same $m$ on all faces.

CHECKED by hand, with the mixed derivative algebra kernel-checked. For $m>0$,
\[
 \operatorname{Var}\left(\sum_x a_x J_x\right)
 \ \ge\ \frac{4m^2}{81(18\sqrt3+2)^2}\sum_x a_x^2,\qquad
 F_a''(0)=\beta m\sum_x a_x^2-\operatorname{Var}\left(\sum_x a_xJ_x\right).
\]
The variance bound has a positive constant independent of side and cutoff for all sufficiently large $\beta$. This is for the displayed normalization of the bare current. It does not give a fixed fractional improvement over $\beta m$.

### Proof and control experiments

For $i=1,2,3$ let $f_i$ multiply the outgoing 1-link at $x$ on the left infinitesimally by the imaginary unit $e_i$, and $g_i$ do so on the outgoing 2-link by $n_x\times e_i$. Write $D_u$ for differentiation and $Z_u=D_u H$. Conditional on all spectator links the vector fields are Haar divergence free, so $E D_u B=E Z_u B$ by integration by parts. This holds even for bounded measurable dependence on the spectators, since the remaining dependence is smooth with bounded derivatives for fixed $D,\beta$. Define
\[
 S_x=\sum_i (Z_{f_i} Z_{g_i}-D_{f_i} Z_{g_i}).
\]
It is gauge invariant because a gauge change rotates the entire orthonormal frame and the contraction sums over it. It has mean zero, and $E S_x B=\sum_i E D_{g_i}D_{f_i}B$ by the product rule twice.

CHECKED by the Lean kernel in [Wilson.lean](../../../work/2026-12-23/b00/Wilson.lean) with axioms listed here. For $P=(w,p)$,
\[
 -\sum_i e_i P(n\times e_i)=(-2n\cdot p,-2w n).
\]
The left side is the mixed derivative of the plaquette since its last link is reversed. Dot the vector part with $n$ of norm one. Thus $E S_x J_y=-2\beta m\,\mathbf1_{x=y}$, as the two specified links occur together only on the one face. For the same reason the contact sum $\sum_i D_{f_i}Z_{g_i}$ equals $2\beta n_x\cdot p_x$. For nonincident links sharing no face the mixed derivative of any sum of bare single-face terms vanishes if the spectator data are untouched. For U(1) the bracket defining $g_i$ vanishes. Integrating the spectator out before forming the scalar can also lose the signal.

For any one of these fields $|D_u Z_u|\le6\beta$ since a link occurs in six faces and its rotation speed is at most one. Hence $E Z_u^2=E D_u Z_u\le6\beta$ and $E Z_u^4=3E Z_u^2 D_u Z_u\le3(6\beta)^2$. Hölder and the contact bound yield $\|S_x\|_2\le(18\sqrt3+2)\beta$. The link origins in $S_y$ are at periodic maximum distance at most one from $y$. For $x$ outside that neighbourhood the second derivative annihilates $S_y$, so $E S_x S_y=0$ exactly, regardless of distant correlations. Each covariance row has at most $3^4$ possible nonzeros. Bounding $2|a_xa_y|\le a_x^2+a_y^2$ and applying Cauchy–Schwarz to the two weighted sums gives the displayed variance inequality. Zero weights cause no division. Differentiating $F_a$ twice gives the identity.

To make uniformity explicit let $c$ be the Haar mass of the geodesic ball of radius $\pi/12$ around 1 on the unit three-sphere. On the event that all $4D^4$ links lie there, all $6D^4$ face real parts are at least $1/2$. Convexity of $\log\int\exp(\beta\sum_p\operatorname{Re}P_p)$ and its value zero at $\beta=0$ imply $m\ge 1/2+\frac{2}{3\beta}\log c$. In particular $m\ge1/4$ for $\beta\ge(8/3)\log(1/c)$.

### What this misses

ARGUED. Even a true local saving on every plaquette says little about the sign of a difference of two extensive susceptibilities. The two upper bounds cannot be subtracted. Nor does the twist interpolate the untwisted tori. For an actual separating cut condition on its surviving links. The score vanishes after projection if both differentiated links are integrated out and the test depends only on surviving links. This follows by the same adjoint identity. The next test has to retain differentiated boundary links or differentiate the conditional density itself. It must bound the signed finite-size remainder with the same bare coupling on both tori. The estimate above does not do that.

## 2. A failure of direct delayed chessboard iteration

[The restriction-removal argument](../../../tools/delayed-chessboard.md) keeps all but eight tile factors even when an earlier failure occurs. In four axes the literal double-cube grouping sacrifices sixteen. The following is a test of the resulting scalar inequality, without asserting that the Wilson measure saturates it.

CHECKED by hand. Suppose the mixed term in the recurrence is $u_j^{R_j-16}M_{j-K}$ with $M_{j-K}$ at least $u_{j-K}$, $R_j\ge16$. Let $K\ge1$ be fixed, $m$ large, and $n_j=2^{2^m-j}$ for $0\le j\le Km$. Put
\[
 u_j=2^{-16^{m-\lfloor j/K\rfloor}} .
\]
In the first $K$ levels this is smaller than $n_j^{-4c}$ for any fixed $c>0$ once $m$ is large. At every subsequent level $u_j^{16}=u_{j-K}$, so the old-failure term alone permits $u_j^{R_j}$, regardless of the nonnegative direct term. Yet $n_{Km}\to\infty$ and $u_{Km}=1/2$. Even a stronger-than-polynomial start cannot make that scalar recurrence alone guarantee a vanishing final failure parameter under a direct budget $x_j=c\log n_j$. One may take $c>4$ to absorb a polynomial tile count of order $n_j^4$. No counterexample to the underlying lattice estimate is claimed.

ARGUED. A larger delay depending on scale would also change the deterministic action-loss factor accumulated across that delay. Test that factor before using a variable delay. A more local alternative would keep the missing sixteen tests in a conditional estimate for the exceptional region. Its cost must be bounded in the original reflected measure. A separate bound for each failure times an unbounded number of scales does not suffice.

### Verification for the first two tests

The only Lean statements for the local twist are the quaternion identity and its unit-axis contraction. The probability, support, positivity and limiting arguments here are hand checks. No proof of the Wilson box threshold, a continuum mass gap or a new lane result is asserted.

## 3. A test on the actual doubling cost

CHECKED by hand, conditional. The [opposite-face covariance test](../../../tools/slab-force-covariance.md) combines differentiation of a conditional mean from [paper 5, p. 10](https://arxiv.org/pdf/2612.35953#page=10) with the distinction in paper 24 between a force product and its contact correction. The library's slice-affinity and balanced-seam entries explain the four-cycle viewpoint. This test uses a mixed derivative of the endpoint kernel at the original coupling. It requires no interpolation to a weakened cut.

### Geometry and normalization

Take even $D\ge4$. At step $i=0,1,2,3$, the first $i$ sides have length $2D$ and the rest length $D$. Treat the next side as time. Use $x,y$ for the spatial links at times $0,D/2$ with normalized product Haar measure on each slice. Define the slab kernel $K(x,y)$ by integrating all remaining links in one half, including its temporal links, with half weight for each spatial plaquette in either endpoint. Unit total weight results upon gluing. Time reflection interchanges $x,y$, preserves Haar and inverts the temporal links. Independent gauge changes at the two ends can be extended to the slab by change of integration variables.

Write $Z_i$ for the torus partition function at step $i$. Direct multiplication gives
\[
 Z_i=\int K(x,y)^2\,dx\,dy,\quad Z_{i+1}=\operatorname{Tr}[(K^*K)^2],
 \quad c_i=2\log Z_i-\log Z_{i+1}=-\log P_i .
\]
There are four half-periods in the second trace. Thus $16\log Z_0-\log Z_4=8c_0+4c_1+2c_2+c_3$. The bound $b_i\le1/3001$ in the tool gives $c_i\le1/1500$, sufficient even with the factors of two. Nonnegativity follows from the affinity being at most one. This is a finite identity at a common bare coupling. Taking even sides is a choice for this test.

For each fixed pair of faces, sample a single slab interior with density proportional to its weight. In orthonormal Lie directions, let $F_L=d_x H$, $F_R=d_y H$. No plaquette meets both end slices, so the contact term vanishes. The mixed log derivative equals $\operatorname{Cov}(F_L,F_R\mid x,y)$. Terms depending on the adjacent face alone disappear from the covariance. Global Poincaré bounds on the entire link space are stronger than required. The first family of scalar tests is invariant under the $x$ gauges. The components in the second family are invariant under the $y$ gauges, since this action is independent of $x$.

### A midpoint and a failed shortcut

Given $x,y$, take an interior spatial slice $z$ separating the halves of this slab, for example at the integer part of $D/4$. Once $z$ is fixed the remaining integrals factor. Form
\[
 l(z)=A_x^{1/2}(E[F_L\mid z]-EF_L),\qquad
 r(z)=B_{xy}^{1/2}(E[F_R\mid z]-EF_R).
\]
Here and in this paragraph all expectations are conditional on $x,y$. Then the weighted mixed derivative is $E[l r^\top]$. For independent $z,z'$ let $L=l(z)\cdot l(z')$, $R=r(z)\cdot r(z')$. Expanding gives
\[
 \|E[l r^\top]\|_{\rm HS}^2=E[LR]\le\tfrac12E[L^2+R^2]
 =\tfrac12\big(\operatorname{Tr}[(E l l^\top)^2]+\operatorname{Tr}[(E r r^\top)^2]\big).
\]
Averaging this upper bound under the two-face law gives an alternative sufficient test. Keep the trace of each square. The square of its trace can pay for the number of modes again. It is permissible to drop this majorant if the two responses occupy different directions in the space of functions of $z$.

The local test from §1 gives a precise negative result here. A score made by the ordered adjoints on links strictly inside the left subslab has zero expectation conditional on $x,y,z$, provided its fields preserve those fixed links and satisfy the adjoint identity there. Subtracting any such score from $F_L$ with coefficients depending only on $x,y,z$ changes neither $l(z)$ nor the true mixed term. It may lower an unconditioned second moment used in a preliminary bound. The response that has to be estimated is the change of the conditional **mean** with $z$. Moving a derivative to a retained link changes the problem and requires its own contact calculation.

### A quantitative abelian control

CHECKED by hand. Consider one real transverse Fourier amplitude of the *noncompact free* lattice gauge field with periodic time of length $D$ and spatial momentum $(2\pi/D,0,0)$. A polarization in direction two has temporal difference energy and spatial difference multiplier $|e^{2\pi i/D}-1|^2$. Equivalently take the following scalar control directly, for $\alpha>0$,
\[
 H(q)=\frac{\alpha}{2}\sum_{j\bmod D}
 \big((q_{j+1}-q_j)^2+\omega^2 q_j^2\big),\qquad
 \omega=2\sin(\pi/D).
\]
Let $\kappa=2\operatorname{arsinh}(\omega/2)$. For nonzero time displacement the inverse precision solves the homogeneous second-difference equation with diagonal $2+\omega^2=2\cosh\kappa$ and off-diagonals $-1$. The periodic solution away from zero is proportional to $e^{-\kappa j}+e^{-\kappa(D-j)}$. Thus the correlation of the two opposite slices is $\rho=\operatorname{sech}(D\kappa/2)$.

Normalize each coordinate to variance one. The joint endpoint law is the squared half-period kernel divided by its integral. Conditional on the first value $x$ the other is normal with mean $\rho x$ and variance $v=1-\rho^2$. Its square-root density has inner product $\exp[-\rho^2(x-x')^2/(8v)]$ with the row at $x'$ by completing the square. Squaring and integrating over a normal difference of variance two gives
\[
 P=\sqrt{1-\rho^2}=\tanh(D\kappa/2),\qquad
 -\log P\ge\log\coth\pi>2e^{-2\pi}>1/800 .
\]
Here $D\kappa/2\le\pi$, and $\log((1+s)/(1-s))>2s$ for $0<s<1$. For the loose last comparison use $2\pi<7$ and $(11/4)^7<1600$ with $e<11/4$. This mode alone, with weight eight, exceeds $1/100$. Independent factors multiply purities. No zero mode is needed for the failure. This check is on the free oscillator, with no claim about the full compact U(1) integral.

The same computation calibrates the test on the noncompact Gaussian analogue, where all differentiations are integrable. One may take $A=1$ and $B=v$. Indeed for independent standard normals $X,Y$, the derivative of $E[f(X)f(tX+\sqrt{1-t^2}Y)]$ is $E[f'(X)f'(tX+\sqrt{1-t^2}Y)]$ by two integrations by parts for $0<t<1$. Integrating and using Cauchy–Schwarz gives the variance bound, and rescaling gives $v$ conditionally. The mixed log derivative is $\rho/(2v)$. Hence $b=\rho^2/(4v)$ and $-\log P=\tfrac12\log(1+4b)$. The upper estimate $2b/(1-b)$ has the correct leading constant for small $b$. The bound accepts, for instance, $\rho=1/32$, for which $b=1/4092$.

### What remains open

ARGUED. On the interacting tori the next calculation is a bound on the weighted change of the opposite boundary force with the middle slice, summed over all spatial modes. In §1 the two derivatives on distinct links commute. The nonabelian input is the bracket in the choice of their axes. Strictly internal scores vanish under the conditioning here. The two restricted variance estimates and the summed covariance bound have not been obtained uniformly as $\beta,D$ grow. A successful small Gaussian example does not supply these inputs.

CHECKED by the Lean kernel in [Slab.lean](../../../work/2026-12-23/b00/Slab.lean), with axiom report, are the rational normalized-mean square inequality, its purity consequence given a deficit bound, the two-copy scalar inequality and the one- and four-cost arithmetic. The integral identifications, real differentiation, spectral interpretation and Gaussian control are hand calculations.
