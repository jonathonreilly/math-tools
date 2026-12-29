---
name: Uniform holonomy bounds with shared interleaved products
does: Sum all spins along a line even after revealing interleaved products and distinguish the resulting mixing from control of the invariant trace.
use_when: Two tests share coarse records and see separate sublists of a long ordered SU(2) product.
kind: decay-and-gaps
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by hand here, conditioning, transfer comparison, all-spin bounds and the cost of a matching character. Lean checked the stated algebra only.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf (§13.1, pp. 30–31, product operator method only). Further derivation from staple-commutator, sections Statement and Why it works. New local extension in parts 4–5 inspired by https://arxiv.org/pdf/2612.39949 Lemma 3.2 and https://arxiv.org/pdf/2612.39952 Supplement S8.
found: 2026-12-26
---

## Statement

**CHECKED by hand.** The results below are applications developed here. Let \(g_1,\ldots,g_n\) be conditionally independent SU(2) variables given an exterior, with arbitrary fixed left and right translates of
\[
 d\mu_\kappa(g)=Z_\kappa^{-1}e^{-\kappa(1-\Re g)}\,dg,\qquad 0\le\kappa\le K-4,\quad K\ge4.
\]
Here \(dg\) denotes Haar probability and \(\Re g=\operatorname{tr}(g)/2\). Each parameter and translation can differ. Set \(H=g_1\cdots g_n\),
\(B=(3\pi e/4)K^{3/2},\ p=1-3/(2K),\ r=1-1/(75K^2)\).
All norms, measures and expectations below are conditional.

1. For \(n\ge4\) the density of \(H\) satisfies \(\|f_H-1\|_\infty\le\delta_n=B^2 p^{n-4}\).
2. Write \(n=2m\), \(m\ge4\). Weight the law by \(a(g_2,g_4,\ldots)\,b(g_1,g_3,\ldots)\) with arbitrary scalar \(L^2\) factors, possibly complex. The resulting measure on \(H\) has a continuous density \(F\) satisfying
\[
 \|F-(\mathbb E a)(\mathbb E b)\|_\infty
 \le B^4 r^{m-4}\|a\|_2\|b\|_2 .
\]
3. For the four-dimensional periodic SU(2) Wilson lattice with Haar link probability, coupling \(\beta\ge0\) and plaquette factor \(\exp(\beta\Re U_p)\), take \(K=4+6\beta\). Use one direction of period \(n\ge4\) as time, with \(M\) spatial sites and other periods at least three. Let \(Z_n\) be the ordinary partition function and \(Z_n^0\) the integral with **all temporal links fixed to the identity**, keeping all spatial links. Then
\[
 0\le\log Z_n^0-\log Z_n\le M\log(1+\delta_n)\le M\delta_n .
 \tag{1}
\]
Thus replacing the four individual rectangular doubling defects by those of the corresponding unprojected transfers incurs total absolute error at most \(240D^3\delta_D\) for side \(D\ge4\). This tends to zero when \(\beta=O(\log D)\). The time direction for the comparison changes at each doubling.

**CHECKED by hand, extension with revealed products (2026-12-26).** Use the same lattice as in part 3. Take \(n=4m+s,\ m\ge4,\ 0\le s<4\). Fix every link off one straight temporal line and expose the final \(s\) links. In each successive quartet \(x,u,v,y\) reveal just
\[
        P=x C v,\qquad Q=u E y,                                  \tag{2}
\]
where \(C,E\) are arbitrary fixed group elements chosen using the exterior. They can both be identities. All assertions are conditional on this whole record, with a continuous choice of conditional law for every value of the products. Redefine \(K=4+12\beta\) and use \(B,r\) above with this \(K\). Write \(\epsilon_m=B^4 r^{m-4}\).

4. Allow \(a\) to depend on **all odd positions** and \(b\) on **all even positions** of these quartets. Both can also use the entire record. For the weighted law of \(H\) the conclusion of part 2 holds with right side \(\epsilon_m\|a\|_2\|b\|_2\). More precisely, for each irreducible dimension \(d\ge2\),
\[
 \|\mathbb E[a b\,\rho_d(H)]\|_{\rm op}
 \le \min(r,B/d)^m\|a\|_2\|b\|_2 .                            \tag{3}
\]
For \(d=2\) one can replace \(r\) by \(1-4/K^2\).

5. Select any \(N\) of the spatial sites. Fix all spatial links and the temporal lines not selected. Use these fixed data alone to choose all connectors. Expose the remainders and products (2) on **every selected line**. The unweighted joint density relative to \(N\) independent Haar variables is between
\[
         (1-\epsilon_m)_+^N\quad\text{and}\quad(1+\epsilon_m)^N . \tag{4}
\]
Any nonnegative integrable reweighting by the record with nonzero mean preserves these bounds. For \(n\ge D,\ N=O(D^3),\ \beta=O(\log D)\), both sides tend to one. In particular \(\epsilon_m\le B^4\exp(-(m-4)/(75K^2))\).

The older tool comes from the library's line and commutator entries. The order of endpoints in [2612.39949, Lemma 3.2](https://arxiv.org/pdf/2612.39949#page=9) and the conditioning issue in [2612.39952, Supplement S8](https://arxiv.org/pdf/2612.39952#page=34) motivated the test in (2). The finite block calculation below was prompted by [2612.39918, §2](https://arxiv.org/pdf/2612.39918) and [2612.39927, Appendix B](https://arxiv.org/pdf/2612.39927#page=10). None of these papers asserts (2)–(4).

## Why it works

**CHECKED.** In the Haar integral at \(t=1-\Re g\), restrict \(2\sqrt{t(2-t)}\,dt/\pi\) to \([0,(1+\kappa)^{-1}]\). This gives \(Z_\kappa\ge4(1+\kappa)^{-3/2}/(3\pi e)\), hence every density is bounded by \(B\).

**CITED** Schur orthogonality and Peter–Weyl for SU(2). There is one irreducible \(\rho_d\) per dimension \(d\ge1\), with character \(\chi_d\). For a central increment the mean representation is scalar with multiplier \(\mathbb E\chi_d/d\). For \(d\ge2\) its modulus is bounded by \(p\) by the adjacent-pair and triple character bound and radial moment in the commutator calculation below. It is also bounded by \(\sqrt B/d\) since the density has Haar \(L^2\) norm at most \(\sqrt B\) and \(\|\chi_d\|_2=1\). Translations preserve the matrix norm. For a measure \(\eta\) on the group, the uniform cost of its nonconstant Fourier terms is bounded by
\[
 \sum_{d\ge2}d^2\left\|\int\rho_d(g)\,d\eta(g)\right\|_{\mathrm{op}} .
\]
When this is finite, the series gives a continuous density by uniform convergence and uniqueness on matrix coefficients. Spend four increments on \(\sqrt B/d\), the rest on \(p\), and use \(\sum_{d\ge2}d^{-2}\le\sum_{d\ge2}1/[d(d-1)]=1\). This proves part 1.

**CHECKED.** For part 2 use the crossed kernel \(T(u,v)=\rho_d(vu)\) with \(v\) odd and \(u\) even. At Haar the kernel of \(TT^*\) is \(\chi_d(uu'^{-1})I/d\), which is \(1/d^2\) times the orthogonal projection onto the matrix coefficients in each vector component. Thus \(\|T\|=1/d\). Moving both tilted laws to Haar costs at most \(\sqrt B\) on each side by the square-root density maps. Translations preserve the Haar calculation. Now spend four pairs on \(B/d\) and all others on the dimension-free crossed bound \(r\) of the commutator calculation below. A unit vector on each side times the corresponding scalar weight tests each matrix entry in arbitrary orthonormal coordinates, giving the operator norm directly. The constant coefficient factors by independence. This proves part 2. The improvement over estimating each matrix entry separately saves a dimension factor.

**CHECKED by hand, input from the library's staple-commutator argument.** Here is the full dimension-free estimate used in parts 1, 2 and 4. Set \(s(g)=\mathbb E(1-x^2)\) for \(x=\Re g,\ g\sim\mu_\kappa\). Integrate the derivative of \(x(1-x^2)^{3/2}e^{\kappa x}\) over \([-1,1]\). The result is \(3=4s+\kappa\mathbb E[x(1-x^2)]\), hence \(3/(4+\kappa)\le s\le3/4\), the latter by pairing \(x,-x\). **CITED** the \(d\) character phases at angle \(\phi\) have exponents \(d-1,d-3,\ldots,1-d\). Take adjacent pairs and one triple when needed. Their mean moduli are \(|\cos\phi|\) and \(|1-4\sin^2\phi/3|\), each at most \(1-\sin^2\phi/2\). This gives \(p\) in part 1.

For independent conjugation-invariant \(g,h\) let \(A=(1-(\Re g)^2)(1-(\Re h)^2)\). Given their scalar parts, quaternion multiplication gives \(\Re[g,h]=1-2A(1-z^2)\) with \(z\) uniform on \([-1,1]\) from the axes. The conditional mean of the squared sine of the commutator angle is \(4(10A-8A^2)/15\ge8A/15\). Centrality and the phase bound give
\[
 \|\mathbb E\rho_d([g,h])\|\le1-\tfrac4{15}s(g)s(h).
\]

Write the crossed operator as \(Tf(v)=\mathbb E_u\rho_d(uv)f(u)\). Translated central increments can be written \(u=L u_0,\ v=v_0 R\) by conjugation invariance. Strip off the two constant unitaries. For the central variables, \(TT^*\) has kernel \(X(vv'^{-1})\), where \(X(h)=\mathbb E_u\rho_d(u h u^{-1})\). The triangle inequality in \(L^2(v)\) followed by Cauchy–Schwarz in \(v'\) gives
\[
 \|T\|^4\le\mathbb E_{v'}\|\mathbb E_v X(vv'^{-1})^*X(vv'^{-1})\|.
\]
Indeed the contribution of \(f(v')\) before the last inequality is bounded by \(\|\mathbb E_v X^* X\|^{1/2}|f(v')|\). The norm must stay inside the outer expectation.

For \(v\sim\mu_\kappa\) and each \(v'\), the law of \(h=vv'^{-1}\) dominates \(b(v')\mu_{2\kappa}\) where
\[
 b(v')=(Z_{2\kappa}/Z_\kappa)e^{-2\kappa(1-\Re v')},
 \qquad \mathbb E b=Z_{2\kappa}Z_{3\kappa}/Z_\kappa^2\ge6^{-3/2}\ge1/15 .
\]
Use \(|hv'-1|^2\le2|h-1|^2+2|v'-1|^2\). Restrict the radial integral to \(t\le2/c\) and substitute \(ct\) to get \(Z_{c\kappa}\ge c^{-3/2}Z_\kappa\) for \(c\ge1\). On the remainder \(X^*X\preceq I\). On the common part expand \(X^*X\) using an independent copy \(u'\). The law of \(u h^{-1}u^{-1}u'h(u')^{-1}\) is central and its trace in the representation equals that of \([h^{-1},u^{-1}u']\). Here \(s(h)\ge3/(2K)\). Averaging the dot product of two independent axes and its square yields \(s(u^{-1}u')=2s(u)-4s(u)^2/3\ge2/K\). Thus
\[
 \|T\|^4\le1-\tfrac1{15}\tfrac4{15}\tfrac3{2K}\tfrac2K
           =1-4/(75K^2),\qquad \|T\|\le r .
\]
For several pairs, integrate the last input first with the earlier inputs held fixed. Apply the same \(L^2\) bound to the preceding pair with later outputs as extra variables. Iterating preserves matrix order. Pair the resulting vector with the output test by Cauchy–Schwarz.

**CHECKED.** In part 3, no square contains two links on the same straight temporal line. Fix every other link. The law on that line has precisely the required independent tilted factors, by the six-staple calculation. Thus its holonomy has conditional density at most \(1+\delta_n\), uniformly even in all other lines. For any nonnegative function of all \(M\) holonomies, integrate one line against this bound and remove it from the function. Repetition gives density at most \((1+\delta_n)^M\) relative to product Haar. No independence of different lines is assumed. The density is continuous since the last link of each line can be changed to the product with unit Haar Jacobian, leaving a continuous integrand on a compact space. Hence the bound holds at the all-identity tuple.

To evaluate that density, start with identity gauge transformation at time zero and use successive partial temporal products at each spatial site to make the first \(n-1\) temporal links identities. The last becomes the holonomy. At fixed temporal links this is a Haar-preserving change of all spatial variables and preserves each plaquette weight. Integrating the first \(n-1\) temporal links now costs one. The density at the all-identity tuple is exactly \(Z_n^0/Z_n\).

For the lower bound let \(X,Y\) denote spatial configurations with spatial plaquette weight \(w\) on each slice. The transfer kernel with temporal links fixed is
\[
 T(X,Y)=\sqrt{w(X)w(Y)}\prod_e \exp(\beta\Re(X_eY_e^{-1})).
\]
It is Hilbert–Schmidt, self-adjoint and positive semidefinite. Indeed \(\Re(X_eY_e^{-1})\) is a Euclidean dot product, and the exponential series is a positive sum of tensor-power Gram kernels. Simultaneous spatial gauge transformations preserve \(T\). Their Haar average \(P\) is an orthogonal projection commuting with \(T\). The last, twisted seam in the preceding change of variables gives
\(Z_n=\operatorname{Tr}(PT^n)\) by Haar averaging, and \(Z_n^0=\operatorname{Tr}(T^n)\). Products here are trace class and the cycle integral follows by pairing two Hilbert–Schmidt factors. The omitted contribution is nonnegative, proving (1).

At each doubling the log-ratio error is \(2e_D-e_{2D}\) where \(0\le e_n\le M\delta_n\). Its absolute value is at most \(2M\delta_D\). Use \(M\le8D^3\) and weights \(8,4,2,1\).

**CHECKED, parts 4–5.** No two links on one straight line belong to the same elementary square. At each selected link \(g\), the six incident plaquettes contribute \(\exp(\langle h,g\rangle)\), with real four-vector \(|h|\le6\beta\) since each staple is a unit quaternion up to the factor \(\beta\). In a quartet change variables from \(x,u,v,y\) to \(P,Q,u,v\) by Haar invariance. The inverse is
\[
 x=P v^{-1} C^{-1},\qquad y=E^{-1}u^{-1}Q.
\]
The first and third link terms now depend only on \(v\), the other two only on \(u\). Quaternion inversion on the unit sphere is linear conjugation, and multiplication by a fixed unit is orthogonal. Thus the new tilts have lengths at most \(12\beta\). They may vanish. All \(u,v\) over all quartets of this line are conditionally independent. The normalizers are strictly positive and continuous. No division by the probability of a small neighborhood of the record enters the bound.

The quartet matrix is
\[
 \rho_d(P v^{-1} C^{-1})\,\rho_d(uv)\,\rho_d(E^{-1}u^{-1}Q).
\]
The outer factors are pointwise unitaries on the output and input spaces respectively. Thus the middle factor has exactly the crossed norm required above. The final fixed links only add a unitary. Taking the supremum over unit spin vectors proves (3), and the summation in part 2 proves the density bound. For (4) condition successively on the full remaining lines including their products. For any nonnegative test replace one holonomy by a Haar integral using the one-line upper or lower inequality. The new test ignores that line, so the next inequality applies by conditioning again under the original law. This needs no independence between sites.

**CHECKED, a gauge-covariant choice.** Leave one reference line unselected. A connector \(C\) joins the end of \(x\) to the beginning of \(v\). Follow a spatial path to the reference site, advance one time step on that line, and return on the next spatial slice. Use the analogous connector \(E\) across the gap in \(u E y\). Both are exterior. Then \(P,Q\) transform as open parallel transports, and traces after closing each along exterior paths are invariant. Restricting the conditioning to those traces preserves (4) by averaging. Identity connectors alone would give no such covariance under independent gauge changes at different times.

**CHECKED, independent defining-representation calculation.** After removing translations let \(p=(a,b,b,b)\), \(q=(c,h,h,h)\) be the second moments of the four real coordinates of \(v,u\), respectively. The coordinates are pairwise orthogonal by the axis symmetry, \(a+3b=c+3h=1\) and \(1/K\le b,h\le1/4\). For \(\rho_2\) the matrix is real-linear in quaternion coordinates. Only the four coordinate functions tensored with the spin space contribute. With normalized coordinates the block in row \(i\), column \(j\) is \(\sqrt{p_i q_j}\rho_2(e_j e_i)\), where \(e_0,e_1,e_2,e_3=1,\mathbf i,\mathbf j,\mathbf k\) in that order. Multiply rows on the left by \(\rho_2(e_i^{-1})\) and columns on the right by \(\rho_2(e_j^{-1})\). This gives the scalar matrix \(\operatorname{diag}(\sqrt p)S\operatorname{diag}(\sqrt q)\) tensored with the identity, with
\[
 S_{ij}=+1\text{ if }i=0,\ j=0\text{ or }i=j,\quad -1\text{ otherwise}.
\]
On the two-dimensional spatial sum-zero space the matrix acts by \(2\sqrt{bh}\). On the scalar coordinate and the normalized sum of spatial coordinates it is
\[
 \begin{pmatrix}\sqrt{ac}&\sqrt{3ah}\\\sqrt{3bc}&-\sqrt{bh}\end{pmatrix}.
\]
Its squared Frobenius norm \(1-8bh\) dominates \(4bh\) since \(bh\le1/16\). Consequently \(\|T\|\le\sqrt{1-8bh}\le1-4bh\le1-4/K^2\). At Haar, \(SS^t=4I\) gives the exact value \(1/2\), in agreement with the separate Schur calculation.

**CHECKED, kernel scope.** In this batch `work/Checks.lean` checks the abstract product identity and commuting collapse for \(C=E=1\), the sixteen quaternion signs, row orthogonality, the spatial formula and scalar trace arithmetic. The last algebraic checks use rational variables. Their extension by continuity, all conditioning, integration, operator norms and trace comparisons here are hand arguments.

## Limits

**CHECKED.** Part 1 is a smoothing result that also has abelian analogues. Part 2 requires the crossed order. In U(1) choose the two weights to cancel the character of the product on their own sublists. The weighted character integral is exactly one, with no decay of this kind. If \(\kappa=0\) the constant coefficient is then zero. Letting one test read the entire product defeats the result in SU(2) as well.

**CHECKED.** The trace comparison only bounds the discarded gauge-dependent states. It leaves every invariant excitation, including any number of nearly degenerate invariant states. For example, tensor a transfer with an independent gauge-trivial two-state transfer having eigenvalues \(1,s\) with \(0<s<1\). This leaves \(Z_n^0/Z_n\) unchanged and adds \(\log[(1+s^n)^2/(1+s^{2n})]\) to its doubling defect. The addition tends to \(\log2\) if \(n(1-s)\to0\). This tests the inference from (1), without changing the claim about the original lattice.

**CHECKED obstruction for an invariant insertion.** Take \(n=2m\) and the scalar kernel \(C(u,v)=\chi_d(v_1u_1\cdots v_m u_m)\) across the even and odd lists. Let \(J(C)\) be the infimum of \(\sum_i\|a_i\|_2\|b_i\|_2\) over decompositions \(C=\sum_i a_i(u)b_i(v)\) converging in \(L^2\). It equals the sum of singular values by the singular value expansion and duality with the partial isometry matching the two singular bases. Indeed each rank-one term paired with that isometry has absolute value at most its product of norms. Here the rank is finite by expanding the trace. By part 1 and character orthogonality,
\(\|C\|_{HS}^2=\mathbb E|\chi_d(H)|^2\ge1-\delta_{2m}\).
Taking the trace in the crossed estimate costs at most \(d\), so \(\|C\|_{\rm op}\le d r^m\) for \(d\ge2\). Since the sum of squared singular values is bounded by their maximum times their sum,
\[
 J(C)\ge(1-\delta_{2m})/(d r^m).
\]
Thus for fixed \(d\) and \(K=O(\log m)\) even a single invariant character can cost an exponential in \(m/K^2\).

**CHECKED independently at Haar.** In the trace expansion sum over the \(2m\) cyclic matrix indices. Each list sees every index once, paired within its own \(m\) matrix entries. The products on each side, multiplied by \(d^{m/2}\), form orthonormal systems by matrix coefficient orthogonality. Their matching is a permutation. The \(d^{2m}\) singular values are all \(d^{-m}\). Hence \(J(C)=d^m\), exactly offsetting the crossed contraction \(d^{-m}\). Pairing \(C\) with its conjugate gives one.

**CHECKED, falsifiers for revealed products.** In U(1), the quartet product is exactly \(P Q C^{-1} E^{-1}\), hence conditionally deterministic. Even SU(2) fails if one reveals the two consecutive products \(xu,vy\). The distinction is the crossing of the pairs. With (2) the matching character still defeats inexpensive separation. At fixed record the same singular-value argument as above, now using (3) and part 4, gives
\[
 J(\chi_d(H))\ge (1-\epsilon_m)_+/(d\,r^m).
\]
Thus a decomposition followed by absolute values can spend all the gain. A gauge transformation setting links to identity generally changes (2). Evaluating the density with these extra data held fixed has no established interpretation as the unprojected transfer ratio in (1).

## Tried on

- **Yang–Mills (2026-12-22), CHECKED for removal of the gauge projector.** In particular for the adjoint loop the bound includes separate tests on alternating links even though center symmetry alone gives no cancellation. For a box estimate test first whether the desired term survives in \(\operatorname{Tr}(PT^n)\). If so, (1) alone cannot bound it. The two-state example rules out a purity deduction from this comparison. **CHECKED failure of inexpensive separation for a matching loop character.** Even spin one (\(d=3\)) passes the center test and incurs the obstruction just computed. **ARGUED, worth testing further.** A useful application of part 2 would have to exploit extra decay of coefficients or retain cancellations between terms when summing an actual boundary function.
- **Yang–Mills (2026-12-26), CHECKED for a line with shared product data.** At fixed physical side on a logarithmic coupling trajectory the cost in (4) vanishes even with all but one line selected. **ARGUED, open for an invariant boundary function.** Test a normalized return kernel by expanding only its dependence on the two remaining lists at fixed record. The sum of products of endpoint norms, times the contraction and spin multiplicities, must fit the available trace budget. A term proportional to the matching adjoint character with order-one coefficient already fails if handled alone. Check that term before any large expansion. No estimate here controls the full invariant trace.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Calculated a Haar component of a four-packet product after retaining the action and both interleaved products. Outcome: PROVED (226)–(232). Even under the squared response the mean error is exponentially small in length divided by beta. A commutator is identically one in light. Uniformity at a prescribed rare record does not follow. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
