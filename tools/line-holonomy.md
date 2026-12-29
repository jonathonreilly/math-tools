---
name: Summing spins along a conditionally independent line
does: Convert two representation bounds into a uniform holonomy density estimate and a cost for imposing Gauss projection.
use_when: A long group product has independent conditional increments and a trace requires summation over every spin.
kind: decay-and-gaps
field: Compact group harmonic analysis and lattice gauge theory
status: conditional
checked: Codex derived the Fourier sum, the multiple-line argument and the transfer comparison by hand. Lean checked the partial sum, singular value inequality and box error arithmetic.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000201-delsarte-lp-limit/delsarte-lp-limit.pdf (§13.1, pp. 30–31, product operator method only). Further derivation from staple-commutator, sections Statement and Why it works.
found: 2026-12-22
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

## Why it works

**CHECKED.** In the Haar integral at \(t=1-\Re g\), restrict \(2\sqrt{t(2-t)}\,dt/\pi\) to \([0,(1+\kappa)^{-1}]\). This gives \(Z_\kappa\ge4(1+\kappa)^{-3/2}/(3\pi e)\), hence every density is bounded by \(B\).

**CITED** Schur orthogonality and Peter–Weyl for SU(2). There is one irreducible \(\rho_d\) per dimension \(d\ge1\), with character \(\chi_d\). For a central increment the mean representation is scalar with multiplier \(\mathbb E\chi_d/d\). For \(d\ge2\) its modulus is bounded by \(p\) by the adjacent-pair and triple character bound and radial moment in [staple-commutator](staple-commutator.md). It is also bounded by \(\sqrt B/d\) since the density has Haar \(L^2\) norm at most \(\sqrt B\) and \(\|\chi_d\|_2=1\). Translations preserve the matrix norm. For a measure \(\eta\) on the group, the uniform cost of its nonconstant Fourier terms is bounded by
\[
 \sum_{d\ge2}d^2\left\|\int\rho_d(g)\,d\eta(g)\right\|_{\mathrm{op}} .
\]
When this is finite, the series gives a continuous density by uniform convergence and uniqueness on matrix coefficients. Spend four increments on \(\sqrt B/d\), the rest on \(p\), and use \(\sum_{d\ge2}d^{-2}\le\sum_{d\ge2}1/[d(d-1)]=1\). This proves part 1.

**CHECKED.** For part 2 use the crossed kernel \(T(u,v)=\rho_d(vu)\) with \(v\) odd and \(u\) even. At Haar the kernel of \(TT^*\) is \(\chi_d(uu'^{-1})I/d\), which is \(1/d^2\) times the orthogonal projection onto the matrix coefficients in each vector component. Thus \(\|T\|=1/d\). Moving both tilted laws to Haar costs at most \(\sqrt B\) on each side by the square-root density maps. Translations preserve the Haar calculation. Now spend four pairs on \(B/d\) and all others on the dimension-free crossed bound \(r\) of [staple-commutator](staple-commutator.md). A unit vector on each side times the corresponding scalar weight tests each matrix entry in arbitrary orthonormal coordinates, giving the operator norm directly. The constant coefficient factors by independence. This proves part 2. The improvement over estimating each matrix entry separately saves a dimension factor.

**CHECKED.** In part 3, no square contains two links on the same straight temporal line. Fix every other link. The law on that line has precisely the required independent tilted factors, by the six-staple calculation. Thus its holonomy has conditional density at most \(1+\delta_n\), uniformly even in all other lines. For any nonnegative function of all \(M\) holonomies, integrate one line against this bound and remove it from the function. Repetition gives density at most \((1+\delta_n)^M\) relative to product Haar. No independence of different lines is assumed. The density is continuous since the last link of each line can be changed to the product with unit Haar Jacobian, leaving a continuous integrand on a compact space. Hence the bound holds at the all-identity tuple.

To evaluate that density, start with identity gauge transformation at time zero and use successive partial temporal products at each spatial site to make the first \(n-1\) temporal links identities. The last becomes the holonomy. At fixed temporal links this is a Haar-preserving change of all spatial variables and preserves each plaquette weight. Integrating the first \(n-1\) temporal links now costs one. The density at the all-identity tuple is exactly \(Z_n^0/Z_n\).

For the lower bound let \(X,Y\) denote spatial configurations with spatial plaquette weight \(w\) on each slice. The transfer kernel with temporal links fixed is
\[
 T(X,Y)=\sqrt{w(X)w(Y)}\prod_e \exp(\beta\Re(X_eY_e^{-1})).
\]
It is Hilbert–Schmidt, self-adjoint and positive semidefinite. Indeed \(\Re(X_eY_e^{-1})\) is a Euclidean dot product, and the exponential series is a positive sum of tensor-power Gram kernels. Simultaneous spatial gauge transformations preserve \(T\). Their Haar average \(P\) is an orthogonal projection commuting with \(T\). The last, twisted seam in the preceding change of variables gives
\(Z_n=\operatorname{Tr}(PT^n)\) by Haar averaging, and \(Z_n^0=\operatorname{Tr}(T^n)\). Products here are trace class and the cycle integral follows by pairing two Hilbert–Schmidt factors. The omitted contribution is nonnegative, proving (1).

At each doubling the log-ratio error is \(2e_D-e_{2D}\) where \(0\le e_n\le M\delta_n\). Its absolute value is at most \(2M\delta_D\). Use \(M\le8D^3\) and weights \(8,4,2,1\).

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

## Tried on

- **Yang–Mills (2026-12-22), CHECKED for removal of the gauge projector.** In particular for the adjoint loop the bound includes separate tests on alternating links even though center symmetry alone gives no cancellation. For a box estimate test first whether the desired term survives in \(\operatorname{Tr}(PT^n)\). If so, (1) alone cannot bound it. The two-state example rules out a purity deduction from this comparison. **CHECKED failure of inexpensive separation for a matching loop character.** Even spin one (\(d=3\)) passes the center test and incurs the obstruction just computed. **ARGUED, worth testing further.** A useful application of part 2 would have to exploit extra decay of coefficients or retain cancellations between terms when summing an actual boundary function.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Charged the extra product on any nonempty subarray before summing, and compared ordinary products with Haar at their own variance. Outcome: PROVED (239)–(241). Bare coarse measurements need not approximate a local mark normalized to unit variance. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
