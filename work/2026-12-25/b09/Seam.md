# What survives after the two boundary scores cancel?

**ARGUED.** This is a test for the full, untwisted Wilson trace. The [fixed-marginal path lemma](../../../tools/balanced-seam.md) is a new application in this survey. It combines three ideas. [Lenzi, §5](https://arxiv.org/pdf/2612.40526#page=7) cancels a common leading slope before integrating. [Painsky and Gilberg, supplement B.5](https://amichai.sites.tau.ac.il/_files/ugd/6408ff_2a157aac5fa347c684551c615a13f485.pdf#page=5) choose interpolation coordinates adapted to marginal constraints. [Liu, §3.4](https://arxiv.org/pdf/2612.40513#page=14) changes a tested operator in directions invisible to the pairing. None of them proves this Wilson estimate. Relative to the library's slice-affinity argument, which reveals boundary coordinates, the change here is to vary the interaction and project away *both* additive boundary scores at every strength.

## 1. The finite rectangles

**CHECKED by hand.** Use normalized Haar measure per link and one weight \(\exp[\beta(\tfrac12\operatorname{Re tr} U_p-1)]\) per unoriented plaquette. Set \(Z_j\) equal to the partition function with the first \(j\) periods doubled from the common even integer \(D\ge6\) and the rest unchanged. At doubling \(j+1\) make that direction time. Use the spatial link configurations as time slices. A step has half the spatial weight on each of its two endpoints and the integral of all joining plaquette weights over independent temporal links. This is a strictly positive continuous real symmetric kernel \(T\). Time reversal inverts the temporal links and preserves each plaquette trace. Multiplication of kernels with the same spatial Haar reference followed by closing the time direction counts each factor once. Thus, with \(K=T^{D/2}\) using composition,
\[
  Z_j=\|K\|_{HS}^2,\quad Z_{j+1}=\mathrm{Tr}[(K^*K)^2],\qquad
  P_j=Z_{j+1}/Z_j^2,\quad
 16\log Z_0-\log Z_4=\sum_{j=0}^3 2^{3-j}(-\log P_j).
\]
No choice of phase, vacuum or test field entered. These are four different transverse boxes. The two lengths in each ratio have the **same** coupling.

In one step inside that half path replace \(\beta\) by \(s\in[0,\beta]\) only on the plaquettes joining its two slices. Use a middle step so both ends have at least one unchanged step before the cut. Call the resulting kernel \(K_s\). At zero the two half paths are independent with their respective outer values pinned, so \(K_0\) is a product. At \(\beta\) the unmodified kernel returns. The score is
\[
 S_s(x,y)=E_s\left[\sum_{e} (\tfrac12\operatorname{Re tr} U_{p_e}-1)
                        \,\middle|\, x,y\right]
\]
under the ordinary half-path law at the specified \(s\). Compactness and finitely many edges justify differentiating. Use the scaled boundary law \(\pi_s\) of the lemma **only after** this conditional expectation. The target marginals are exactly those of the two opposite slices under the original periodic \(D\)-step law.

**CHECKED, conditional.** If on each rectangle
\[
 \int_0^\beta\inf_{a,c}\|S_s-a(x)-c(y)\|_{L^2(\pi_s)}\,ds\le1/55, \tag{1}
\]
then \(1-P_j\le2/3025\), \(-\log P_j\le2/3023\), giving \(30/3023<1/100\). The lemma uses no microscopic area factor. An estimate of the integral may still incur one. There is no bound on (1) here.

## 2. First nonconstant interaction in the SU(2) seam

**CHECKED by hand.** Fix the two spatial link configurations \(X,Y\) immediately bordering the cut. Orient the spatial edges arbitrarily. For \(e=(u,v)\) let
\(h_e=\operatorname{Re}(X_e g_v Y_e^{-1} g_u^{-1})\)
in unit quaternions, with real part equal to half the fundamental trace. The \(g\)'s are independent Haar temporal links before weighting. Set \(m(s)=\int e^{s\operatorname{Re}g}\,dg\). Remove the common scalar \((e^{-s}m(s))^{|E|}\) from the seam kernel. The remainder is
\[
 W_s(X,Y)=E_g\prod_e (1+d_e),\qquad d_e=e^{s h_e}/m(s)-1.
\]
Each \(d_e\) integrates to zero in either incident variable with the other held fixed. Every nonempty set of selected edges having a leaf gives zero, even allowing higher powers inside \(d_e\). In a simple spatial torus with periods at least six, the first possibilities are four distinct edges of an elementary square. Each unoriented square occurs once. The coefficient is the integral of the product of its four linear terms, with no factorial.

Put \(t_C(X)=\operatorname{Re} X_C\), the real part of the ordered product around \(C\), using inverses on backward edges. Reversing an edge and swapping the incident variables does not change its scalar. Each linear term along an oriented cycle is \(g_u^T R_e g_v\) on \(\mathbb R^4\), where \(R_e\) multiplies on the left by \(X_e\) and on the right by \(Y_e^{-1}\). The uniform unit vector has second moment \(I/4\). Integrating the four vertices gives \(4^{-4}\operatorname{Tr}_{\mathbb R^4} R_C\). The product acts by \(v\mapsto X_C v Y_C^{-1}\), whose trace is \(4t_C(X)t_C(Y)\). Consequently
\[
 W_s=1+\frac{s^4}{64}\sum_C t_C(X)t_C(Y)+O(s^6). \tag{2}
\]
The periods are even, so the spatial torus is bipartite. Negate the temporal links on one part. Haar measure is preserved, every \(h_e\) changes sign, and \(m\) is even. Thus \(W_s=W_{-s}\), which removes the order-five term. This symmetry also holds for U(1).

An independent normalization check uses the two-dimensional unitary matrices. Each edge contributes \(1/2\) for its trace, each vertex contraction of \(g\) with its inverse gives \(1/2\) by the orthogonality of the two columns under Haar averaging. The two remaining traces contribute \(4t_C(X)t_C(Y)\). This again gives \(1/64\).

Average (2) over the independent disconnected paths conditional on \(x,y\). Define
\(a_C(x)=E_0[t_C(X)\mid x]\), \(b_C(y)=E_0[t_C(Y)\mid y]\).
On taking a logarithmic derivative, the scalar drops out of the residual, and the first mixed score is \(s^3\sum_C a_C b_C/16\). At zero the scaled boundary law is \(\mu\nu\). Orthogonal projection away from all one-end functions replaces each product by
\((a_C-E_\mu a_C)(b_C-E_\nu b_C)\).
In particular for \(G_{CD}=\operatorname{Cov}_\mu(a_C,a_D)\), \(H_{CD}=\operatorname{Cov}_\nu(b_C,b_D)\), the speed in (1) is
\[
 v_s=\frac{s^3}{16}\sqrt{\operatorname{Tr}(GH)}+O(s^5). \tag{3}
\]
For the norm replacement drop the scalar and the product \(K_0(x,y)\), which are absorbed by scaling. The remaining kernel is \(1+O(s^4)\) uniformly at fixed lattice. For any such squared kernel in \([l,h]\), normalize the column factor to integrate to one. The row factors lie in \([1/h,1/l]\), and the column update puts the column factors in \([l/h,h/l]\). Thus the scaled density lies in \([(l/h)^2,(h/l)^2]\). Here it is \(1+O(s^4)\). The norms are comparable for **every** additive correction, hence also for their infima. At fixed lattice the bounded analytic score remainder costs \(O(s^5)\) by the distance triangle inequality. The constants may depend on the box and on \(\beta\) in the untouched steps.

### A bound on the first part of the integral

**CHECKED by hand.** Let \(V\) be the number of spatial sites. For \(0\le s<1/72\), set \(x=72s\), \(A(s)=Vx^4/(1-x)\). Whenever \(A(s)<1/2\), one has
\[
 \int_0^s v_t\,dt\ \le\ -\log(1-2A(s))\ \le\ \frac{2A(s)}{1-2A(s)}. \tag{4}
\]
This bound is uniform over all untouched couplings and all positive buffers. Its useful interval shrinks.

Indeed \(1\le m(t)\le e^t\) by symmetry, \(|d_e|\le 2t\) from \(e^{-2t}\le1+d_e\le e^t\), and \(|d'_e|\le 2e^t\le4\) since \(|m'/m|\le1\). For a connected leafless selection of \(k\) edges there are at most \(V6^{2k}\) possibilities. Double each edge and traverse an Euler tour. Its start and \(2k\) unit steps specify the original edge set. Here \(k\ge4\). Summing absolute component bounds gives at most \(A(t)\). Differentiating one factor at a time gives at most \(2A'(t)\) for the sum of derivative bounds.

Distinct components use disjoint vertex variables. Sum over unordered families, dropping the disjointness restriction **after** taking absolute bounds, and use the exponential series. This gives \(|W_t-1|\le e^{A(t)}-1\) and \(|W'_t|\le2A'(t)e^{A(t)}\). The same inequalities hold after averaging over the two disconnected paths, whose law is fixed at zero. The log derivative of the averaged factor therefore bounds \(v_t\) by \(2A'(t)e^{A(t)}/(2-e^{A(t)})\), since the common scalar is removable. Use \(e^A\le1/(1-A)\) and integrate to obtain (4).

For instance \(s_*=\min\{\beta,1/(504 V^{1/4})\}\) gives \(A(s_*)\le1/2058\) and cost at most \(1/1028\) on every rectangle. This leaves the integral from \(s_*\) to \(\beta\) open.

**CHECKED obstruction to extending this proof.** At \(X=Y=1\) fix any \(s>0\). A single square of centered factors contributes \(c_s=\operatorname{Tr}D_s^4>0\), where \(D_s\) has kernel \(e^{s\operatorname{Re}(g^{-1}g')}/m(s)-1\) on Haar space. It is nonzero, self-adjoint and Hilbert–Schmidt, so the trace is \(\|D_s^2\|_{HS}^2>0\). Tile each layer of the first two spatial directions by disjoint two-by-two blocks of vertices. Their \(V/4\) boundary squares are vertex-disjoint. Just their nonempty subfamilies contribute \((1+c_s)^{V/4}-1\) to the sum of absolute selection weights. Thus a uniform small bound on the absolute expansion of \(W_s-1\) before averaging cannot hold on any fixed positive interval. This does not rule out cancellation in the logarithm or after conditioning on distant boundaries.

## 3. What would falsify the proposed use?

**CHECKED controls.**

- Weak U(1) cannot be excluded by the leaf argument. Even for circle-valued links the same cancellations occur. The two-dimensional real rotation now has trace \(2\cos(\theta_X-\theta_Y)\), and the fourth coefficient for a square is \(\cos(\theta_X-\theta_Y)/8\). In SU(2) the answer is a product of two real individual characters. That difference alone gives no uniform decay.
- The elementary local gain does not beat an unbounded number of faces. For the isolated seam with no buffers and product Haar reference on each spatial slice as target marginals, \(a_C=t_C,\ b_C=t_C\). Two different plaquettes have a private Haar edge, hence zero cross moment. The diagonal second moment is \(1/4\). With \(N\) plaquettes, (3) has leading coefficient \(\sqrt N/64\). This is a test of a **different**, unbuffered system. A proof using isolated plaquette sizes and summing over the cut already loses uniformity in that coefficient. It does not refute (1).
- At any \(s\), \(|\operatorname{Cov}_{\pi_s}(f(x),g(y))|\le2\int_0^s v_t\,dt\) for \(|f|,|g|\le1\). Differentiate \(E_{\pi_t}fg\), whose derivative is twice its pairing with the residual. The marginal product of means is fixed. For two events, take the two signs \(2\mathbf1_E-1\) and \(2\mathbf1_F-1\). An absolute excess over independence larger than \(1/110\) rules out (1). In particular one can test the **actual periodic law** at \(s=\beta\) before trying any matrix scaling.
- A length test can reject a perfect endpoint. On two uniform signs take \(K_s(x,y)=\exp(s(1-s)xy)\) for \(0\le s\le1\). Both end kernels are products. At \(s=1/2\) the covariance is \(\tanh(1/2)>2/55\). Thus (1) is a sufficient, path-dependent test.

**ARGUED next decision.** On a buffered cut, first control the Gram contraction in (3) and a remainder integrated over a cutoff-independent interval. Test the two-event lower bound before attacking the rest of the path. Beyond that interval one needs an integrable residual estimate that distinguishes the two group laws. For example, a rectangle-uniform upper envelope \((1+s)^{-2}/55\) for \(v_s\) suffices. No such envelope, or comparable large-\(s\) control, is known from this survey. A diverging coefficient at the origin alone cannot disprove an integrated bound without a common interval of validity.

## 4. The independent error test from the random graph paper

**CHECKED.** The [threshold argument](../../../tools/threshold-drift.md) looks especially promising when the loss at each finite cutoff is strictly positive yet might shrink to zero. Write its final comparison as \(a d\le b d^2+e\), \(a,b,d>0\), with \(a,b\) fixed and \(e\ge0\) an additional error. If \(2e\le ad\) it still forces \(d\ge a/(2b)\). Merely \(e\to0\) permits \(d=e/a\to0\). Thus any proposed use for the Wilson crossover must make the extra estimate *relative to the unknown margin*, or independently eliminate the small branch. The tree proof gets \(e=0\) by independent Poisson splitting. I found no such transition law in the Wilson problem.

## 5. How much does requiring a short path cost?

**CHECKED.** The distinction is whether the path can be chosen. For any one of the four rectangles, the [converse in the path lemma](../../../tools/balanced-seam.md) proves
\[
 (1-P_j)/2\ \le\ \inf_{\text{paths}} L_j^2\ \le\ (\pi^2/4)(1-P_j).
\]
In this infimum all strictly positive differentiable kernel paths from any product to this particular terminal kernel are allowed. The upper bound mixes the independent opposite slices and the true opposite slices with probabilities \(\cos^2 t,\sin^2 t\). This path requires the terminal law. It is useful for testing proposed inequalities, with no computational shortcut to that law implied.

Here is a separate check of the key comparison. Write \(z\) for the square root of the density of the terminal pair relative to its product of marginals \(\mu\nu\). Each row and column has squared norm one. Put \(m(y)=E_\mu z(x,y)\), \(a(x,x')=E_\nu z(x,y)z(x',y)\), \(u=E_\nu m\). Both \(a,m\) take values in \([0,1]\) by positivity and Cauchy–Schwarz. Closing the four-cycle gives \(P_j=E_{\mu\mu}a^2\), while exchanging the order of integration gives \(E_{\mu\mu}a=E_\nu m^2\). Thus
\[
 u^4\le(E_\nu m^2)^2\le P_j\le E_{\mu\mu}a=E_\nu m^2\le u .
\]
This argument uses only the two marginal constraints. For any goal about vanishing defects the unrestricted path cost has the correct order. The sign example in §3 shows why that conclusion cannot be applied to the physical seam without a further estimate.

**CITED.** The four-slab pairing interpretation and its hyperbolic-secant formula were already recorded in the library's coverage for 2026-12-22, lines 396–402. In that notation the log ratio is the signed integral of
\(S_s(x,y)+S_s(x',y')-S_s(x,y')-S_s(x',y)\).
Indeed the ratio starts at one, so one can integrate the logarithmic derivative. This gives an alternative check that all additive terms should be removed. The pairing identity does not give the residual length in (1).

## 6. Verification boundary

**CHECKED.** [Checks.lean](../../../work/2026-12-25/b09/Checks.lean) and the successful kernel output cover a finite weighted projection identity with zero cross term assumed, the purity-loss and four-rectangle arithmetic given the affinity, distance and logarithm inequalities, the trace of quaternion left/right multiplication, the error comparison in §4 and the four-qubit binary pairing from 2612.40645. The integration, projection in continuous spaces, scaling regularity, Taylor expansion and Wilson path identification above are hand arguments. No implication to an infinite-volume theory has been formally replayed. The first run used an unavailable tactic in the margin proof. Its log is superseded by the successful check after replacing that tactic.

[Mixture.lean](../../../work/2026-12-25/b09/Mixture.lean) and its kernel output check \(u^4\le P\le u\) given positive linear averages preserving constants, exchange of averages, nonnegative \(z\) and unit row and column squared norms. They also check the algebraic numerator identity for the squared speed. The first attempt left two elementary ring simplifications open (log). The corrected proof passes.

[Local.lean](../../../work/2026-12-25/b09/Local.lean) and its kernel output check the rational comparison of speeds in (4) given the exponential bound and the component estimate, the \(1/1028\) arithmetic given the integrated inequality, and the polynomial relation between angles and commutators for [the three-point test](../../../tools/magnitude-angle.md). The counting and integration in (4) are hand arguments. The initial version passed with an unused hypothesis (log), now omitted. All final runs used Lean 4.37.1 with one thread and a 640 MB allocation limit.
