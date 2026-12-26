---
name: Summing spins along a conditionally independent line
does: Obtain uniform holonomy density and separated endpoint estimates on a length scale linear in the maximal tilt, and bound the cost of Gauss projection.
use_when: Independent translated SU(2) increments occur in traversal order and two tests each see one parity of the list.
kind: decay-and-gaps
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: CHECKED by Codex, radial recurrence, ordered blocks, endpoint norms, spin sum, matching lower scale and trace obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Conditional-Reduction-for-Algebraic-Kuga-Satake-Correspondences-September-10-2026/paper.pdf §4.3 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026/paper.pdf §6 (independent slots and permutation pairings, inspiration only). Earlier library method in line-holonomy and staple-commutator, 2026-12-22, based on https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf §13.1. The Wilson calculation is separate.
found: 2026-12-26
---

## Statement

**CHECKED by hand.** This is a revision of the library's line estimate. The new calculation keeps the two tests on independent sets of slots, freezes complementary slots and estimates the resulting long products before summing spins. It is my application. Neither cited manuscript claims a Wilson estimate.

Condition on an exterior. Let $g_1,\ldots,g_n$ be independent SU(2) variables with arbitrary fixed left and right translates of
\[
 d\mu_\kappa(g)=Z_\kappa^{-1}e^{-\kappa(1-\Re g)}\,dg,\qquad
 0\le\kappa\le K-4,\quad K\ge4,
\]
where $dg$ is Haar probability and $\Re g=\operatorname{tr}(g)/2$. Inverses are allowed and the parameters may differ. Put $H=g_1\cdots g_n$, $B=(3\pi e/4)K^{3/2}$, $p=1-3/(2K)$, $r=1-1/(75K^2)$, $L=\lceil 2K\rceil$. All expectations and norms are conditional.

1. For $n\ge 1$ the continuous density satisfies
\[
 \|f_H-1\|_\infty\le\delta_n,\qquad
 \delta_n=\frac{1+p^n}{(1-p^n)^3}-1.
\]
For $n\ge4$ one may take the minimum with the earlier $B^2p^{n-4}$.
2. For $n=2m$ put $b=\lfloor m/(2L)\rfloor$. For each irreducible $\rho_d$ of dimension $d\ge2$, and square-integrable vectors $a$ of the even links and $c$ of the odd links, one has
\[
 |\mathbb E\langle a,\rho_d(H)c\rangle|
 \le R_d\|a\|_2\|c\|_2,\qquad R_d=\min\{r^m,(5/(4d))^b\}.
 \tag{1}
\]
For scalar, possibly complex $a,c$, weight the law by $ac$. For $m\ge4$ the resulting measure has a continuous density $F$ with
\[
 \|F-(\mathbb E a)(\mathbb E c)\|_\infty
 \le \min\{B^4r^{m-4},\ 6(5/8)^b\}\|a\|_2\|c\|_2 .
 \tag{2}
\]
Use the second bound in the minimum only for $b\ge3$. In particular the cost to make the second bound small at fixed tolerance is linear in $K$.

3. On a four-dimensional periodic Wilson lattice with Haar probability, plaquette factor $\exp(\beta\Re U_p)$ and $\beta\ge0$, take $K=4+6\beta$. In a direction of period $n\ge4$ with $M$ spatial sites and other periods at least three, let $Z_n$ be the ordinary partition function and $Z_n^0$ the integral with temporal links fixed to identity and every spatial link retained. Then
\[
 0\le \log Z_n^0-\log Z_n\le M\log(1+\delta_n)\le M\delta_n .
 \tag{3}
\]
The absolute error from replacing the four rectangular doubling defects by their unprojected versions totals at most $240D^3\delta_D$ at side $D\ge4$, changing the time direction at each step. This vanishes when $\beta=O(\log D)$. The same comparison holds for the action with the additive plaquette constant.

## Why it works

**CHECKED, the spin dependence.** The extra power of $d$ in the exponent below removes the growing prefactor in the old smoothing bound. For $\kappa>0$ write
\[
 I_j=\frac1\pi\int_0^\pi e^{\kappa\cos t}\cos(jt)\,dt,\qquad
 J_j=\frac{\kappa^j}{\pi(2j-1)!!}\int_{-1}^1 e^{\kappa x}(1-x^2)^{j-1/2}\,dx .
\]
Use $(-1)!!=1$. The first two entries agree by substitution and integration by parts. Differentiating $\sin(jt)e^{\kappa\cos t}$ under integration gives $\kappa(I_{j-1}-I_{j+1})=2j I_j$ for $j\ge1$. Write $E_j$ for expectation with the normalized integrand of $J_j$. Integrating the derivatives of $e^{\kappa x}(1-x^2)^{j+1/2}$ and $x e^{\kappa x}(1-x^2)^{j-1/2}$ gives
\[
 J_{j+1}/J_j=E_j x,\qquad
 \kappa J_{j-1}/J_j=(2j-1)E_j(1-x^2)^{-1}=2j+\kappa E_j x .
\]
This proves $I_j=J_j$ by recurrence. In particular
\[
 (2j+1)E_j x=\kappa E_j(1-x^2)\le2\kappa(1-E_j x),
 \qquad 0\le I_{j+1}/I_j\le\frac{2\kappa}{2\kappa+2j+1}\le p .
\]
CITED Weyl integration, Schur orthogonality and Peter–Weyl for SU(2). The normalized character is $\sin(dt)/(d\sin t)$ at class angle $t$ with Haar density $2\sin^2t/\pi$. Hence the central multiplier is $(I_{d-1}-I_{d+1})/[d(I_0-I_2)]=I_d/I_1\le p^{d-1}$. At $\kappa=0$ every nontrivial multiplier is zero. Translations and inversions preserve the norm. Independence multiplies the bounds. Each nonconstant Fourier term costs at most $d^2 p^{n(d-1)}$ in uniform norm. Summation gives $\delta_n$ and a continuous density by uniqueness. In particular $p^L\le e^{-3}<1/20$ by the degree-eight exponential sum. Thus any length-$L$ product has density at most $8400/6859<5/4$.

**CHECKED, keep the order of the two endpoint tests.** At Haar the operator
\[
 (Tc)(u)=\int\rho_d(vu)c(v)\,dv
\]
has norm $1/d$. Indeed $TT^*$ has kernel $\chi_d(uu'^{-1})I/d$, the orthogonal matrix-coefficient projection divided by $d^2$ on each component. Two independent laws of densities bounded by $A$ give norm at most $A/d$ by the two square-root density maps. This also holds on **lists** when the kernel reads only their products. Conditional expectation onto the product contracts the input norm and lifting an output from the product is isometric.

Split the list of pairs $(v_i,u_i)=(g_{2i-1},g_{2i})$ into consecutive groups of $2L$ pairs. In each group:

* In its first $L$ pairs fix all $u_i$. In its last $L$ pairs fix all $v_i$. Fix both variables in the leftover pairs outside the groups.
* The first half is now a product $V$ of $L$ independent translated odd increments. The second is a product $U$ of $L$ independent translated even increments. The word is exactly $VU$. None of the intervening constants has to commute. Both densities are bounded by $5/4$.
* Integrate the last live odd list against its kernel, producing a function of that even list and the earlier odd lists. Continue from right to left, carrying integrated even lists as parameters. Fubini and the operator norm give $(5/(4d))^b$. Fixed unitary factors cost one. Cauchy–Schwarz in the frozen variables recovers the original two $L^2$ norms. Neither endpoint has been required to factor across groups.

Apply this to scalar weights times arbitrary unit vectors to bound each Fourier matrix in operator norm. The constant term factors by independence. For $b\ge4$ the sum of the uniform costs is bounded by
\[
 (5/4)^b\sum_{d\ge2}d^{2-b}
 \le (5/4)^b\left(2^{2-b}+\frac{2^{3-b}}{b-3}\right)\le12(5/8)^b .
\]

**CHECKED, recover the cyclic trace before estimating.** This sharpens the last bound. For $b\ge1$ and any fixed $x\in\mathrm{SU}(2)$, the scalar kernel $\chi_d(Hx^{-1})$ across the original two lists has operator norm at most $(5/(4d))^b$. After freezing, absorb the terminal constant and $x^{-1}$ into the last $U$. First use independent Haar laws on the $b$ products on each side. Expand the trace cyclically. Each side sees all $2b$ indices once. By matrix-coefficient orthogonality each side has $d^{2b}$ orthogonal functions of norm $d^{-b/2}$. Their matching is a permutation, so every nonzero singular value is $d^{-b}$. Restoring the product densities costs at most $(5/4)^{b/2}$ on each side. Conditional expectation onto products and Cauchy–Schwarz when unfreezing still apply.

In Fourier inversion the degree-$d$ contribution at $x$ is $d\,\mathbb E[ac\,\chi_d(Hx^{-1})]$. Uniform absolute convergence now follows already for $b\ge3$, with cost divided by the two norms at most
\[
 (5/4)^b\sum_{d\ge2}d^{1-b}
 \le (5/4)^b\left(2^{1-b}+\frac{2^{2-b}}{b-2}\right)
 \le 6(5/8)^b .
\]

**CHECKED, earlier bounds for short lists.** Restrict the integral for $Z_\kappa$ with $t=1-\Re g$ and density $2\sqrt{t(2-t)}/\pi$ to $0\le t\le1/(1+\kappa)$. It is at least $4(1+\kappa)^{-3/2}/(3\pi e)$. Hence every link density is bounded by $B$. Character orthogonality bounds the central multiplier by $\sqrt B/d$. Use four such bounds and $p$ for the rest to recover the earlier part 1 by $\sum_{d\ge2}d^{-2}\le1$. For the crossed kernel on one pair the Haar comparison gives $B/d$ and CITED library entry staple-commutator gives $r$. Use four pairs with $B/d$ and all others with $r$ for the first option in (2). Using $r$ throughout gives the first option in (1).

**CHECKED.** In part 3, no square contains two links on the same straight temporal line. Fix every other link. The law on that line has precisely the required independent tilted factors, by the six-staple calculation. Thus its holonomy has conditional density at most \(1+\delta_n\), uniformly even in all other lines. For any nonnegative function of all \(M\) holonomies, integrate one line against this bound and remove it from the function. Repetition gives density at most \((1+\delta_n)^M\) relative to product Haar. No independence of different lines is assumed. The density is continuous since the last link of each line can be changed to the product with unit Haar Jacobian, leaving a continuous integrand on a compact space. Hence the bound holds at the all-identity tuple.

To evaluate that density, start with identity gauge transformation at time zero and use successive partial temporal products at each spatial site to make the first \(n-1\) temporal links identities. The last becomes the holonomy. At fixed temporal links this is a Haar-preserving change of all spatial variables and preserves each plaquette weight. Integrating the first \(n-1\) temporal links now costs one. The density at the all-identity tuple is exactly \(Z_n^0/Z_n\).

For the lower bound let \(X,Y\) denote spatial configurations with spatial plaquette weight \(w\) on each slice. The transfer kernel with temporal links fixed is
\[
 T(X,Y)=\sqrt{w(X)w(Y)}\prod_e \exp(\beta\Re(X_eY_e^{-1})).
\]
It is Hilbert–Schmidt, self-adjoint and positive semidefinite. Indeed \(\Re(X_eY_e^{-1})\) is a Euclidean dot product, and the exponential series is a positive sum of tensor-power Gram kernels. Simultaneous spatial gauge transformations preserve \(T\). Their Haar average \(P\) is an orthogonal projection commuting with \(T\). The last, twisted seam in the preceding change of variables gives
\(Z_n=\operatorname{Tr}(PT^n)\) by Haar averaging, and \(Z_n^0=\operatorname{Tr}(T^n)\). Products here are trace class and the cycle integral follows by pairing two Hilbert–Schmidt factors. The omitted contribution is nonnegative, proving (3).

At each doubling the log-ratio error is \(2e_D-e_{2D}\) where \(0\le e_n\le M\delta_n\). Its absolute value is at most \(2M\delta_D\). Use \(M\le8D^3\) and weights \(8,4,2,1\). In particular, if $D\ge(2K/3)\log(240000D^3)$, then $t=p^D\le1/(240000D^3)$. Since $\delta_D=t(4-3t+t^2)/(1-t)^3\le5t$ for $0\le t\le1/20$, this error costs at most $1/200$ in total.

## Limits

**CHECKED, order of the length scale.** Take all shifts trivial, $\kappa=K-4\ge3$ and both tests constant. For $x=\Re g$, the law of $1-x$ is a gamma law of shape $3/2$ and rate $\kappa$ reweighted by the decreasing function $\sqrt{(2-t)_+}$ at $t=1-x$. Its mean is at most $3/(2\kappa)$ by negative covariance. In dimension two the scalar Fourier multiplier after $2m$ links is at least $(1-3/(2\kappa))^{2m}\ge \exp(-6m/\kappa)$. Thus even unweighted tests preclude a uniform decay length $o(K)$.

**CHECKED.** Part 1 is a smoothing result that also has abelian analogues. Part 2 requires the crossed order. In U(1) choose the two weights to cancel the character of the product on their own sublists. The weighted character integral is exactly one, with no decay of this kind. If \(\kappa=0\) the constant coefficient is then zero. Letting one test read the entire product defeats the result in SU(2) as well.

**CHECKED.** The trace comparison only bounds the discarded gauge-dependent states. It leaves every invariant excitation, including any number of nearly degenerate invariant states. For example, tensor a transfer with an independent gauge-trivial two-state transfer having eigenvalues \(1,s\) with \(0<s<1\). This leaves \(Z_n^0/Z_n\) unchanged and adds \(\log[(1+s^n)^2/(1+s^{2n})]\) to its doubling defect. The addition tends to \(\log2\) if \(n(1-s)\to0\). This tests the inference from (3), without changing the claim about the original lattice.

**CHECKED obstruction for an invariant insertion.** Take \(n=2m\) and the scalar kernel \(C(u,v)=\chi_d(v_1u_1\cdots v_m u_m)\) across the even and odd lists. Let \(J(C)\) be the infimum of \(\sum_i\|a_i\|_2\|b_i\|_2\) over decompositions \(C=\sum_i a_i(u)b_i(v)\) converging in \(L^2\). It equals the sum of singular values by the singular value expansion and duality with the partial isometry matching the two singular bases. Indeed each rank-one term paired with that isometry has absolute value at most its product of norms. Here the rank is finite by expanding the trace. By part 1 and character orthogonality,
\(\|C\|_{HS}^2=\mathbb E|\chi_d(H)|^2\ge1-\delta_{2m}\).
Taking the trace in the crossed estimate costs at most \(d\), so \(\|C\|_{\rm op}\le d R_d\) for \(d\ge2\). Since the sum of squared singular values is bounded by their maximum times their sum,
\[
 J(C)\ge(1-\delta_{2m})/(d R_d).
\]
Thus for fixed \(d\) and \(K=O(\log m)\) even a single invariant character can cost an exponential in \(m/K\).

**CHECKED, approximation also costs rank.** For $b\ge1$ use the cyclic estimate without the prefactor $d$. Suppose $\widetilde C$ is a sum of $s$ separate scalar products of the two lists and $\|C-\widetilde C\|_{L^2}\le\varepsilon$. Project onto the output span of those $s$ products by $Q$. Then $\|(I-Q)C\|_{HS}\le\varepsilon$ and $\|QC\|_{HS}^2\le s\|C\|_{\rm op}^2$. Consequently
\[
 s\ \ge\ (1-\delta_{2m}-\varepsilon^2)(4d/5)^{2b}.
\]
This tests approximations at fixed absolute error and allows arbitrary cancellations inside their rank budget. It applies to a matching character. It does not assert that a centered boundary row of the Wilson transfer contains such a character.

**CHECKED, test an arbitrary row.** Let $\|F_0\|_2\le A$, $A>0$, and $\gamma=|\langle F_0,C\rangle|$. If $F_0$ has an approximation of rank $s$ at error $\varepsilon$, use the projection $Q$ for that approximation. Pair $QF_0$ with $QC$ and the residual with $C$. Cauchy–Schwarz gives
\[
 \gamma\le A\sqrt{s}\,(5/(4d))^b+\varepsilon\sqrt{1+\delta_{2m}} .
\]
Thus an overlap bounded away from zero after normalization and above the error term already forces exponentially many terms. No identification of $F_0$ with $C$ is required.

**CHECKED independently at Haar.** In the trace expansion sum over the \(2m\) cyclic matrix indices. Each list sees every index once, paired within its own \(m\) matrix entries. The products on each side, multiplied by \(d^{m/2}\), form orthonormal systems by matrix coefficient orthogonality. Their matching is a permutation. The \(d^{2m}\) singular values are all \(d^{-m}\). Hence \(J(C)=d^m\), exactly offsetting the crossed contraction \(d^{-m}\). Pairing \(C\) with its conjugate gives one.

## Tried on

- **Yang–Mills (2026-12-22, updated 2026-12-26), CHECKED for removal of the gauge projector.** In particular for the adjoint loop the bound includes separate tests on alternating links even though center symmetry alone gives no cancellation. For a box estimate test first whether the desired term survives in \(\operatorname{Tr}(PT^n)\). If so, (3) alone cannot bound it. The two-state example rules out a purity deduction from this comparison. **CHECKED failure of inexpensive separation for a matching loop character.** Even spin one (\(d=3\)) passes the center test and incurs the obstruction just computed. **ARGUED, worth testing further.** A useful application of part 2 would have to exploit extra decay of coefficients or retain cancellations between terms when summing an actual boundary function.
