---
name: A neighboring-force test for a proposed conditional law
does: Exclude trial spaces by a signed adjacent correlation that vanishes conditionally in the trial and survives in the local curl limit.
use_when: A Gibbs density has a quadratic tangent action but eliminating one direction should couple remaining forces.
kind: counterexample
field: Probability and lattice gauge theory, local extension
status: conditional
checked: I derived the local weak limit and the projection obstruction by hand. Lean checked finite quaternion, symbol, sign and second moment algebra in work/Collinear.lean.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemma 1 motivates the support question only. The argument below is local and uses link-band.md for a tightness estimate.
found: 2026-12-26
---

## Statement

**CHECKED · hand argument, local extension.** Use the four-dimensional periodic SU(2) Wilson probability with independent probability Haar reference on positive links and factor \(e^{-\beta(1-\mathrm{Re\,tr}(U_p)/2)}\) on each geometric square. Let all sides and \(\beta\) tend to infinity with \(\log\beta=O(V)\) for site volume \(V\). Fix a spatial slice. Let \(A\) be any positive trace-one operator on its product Haar space giving this position marginal on all bounded multipliers. Extend an operator on gauge-invariant functions by zero if needed.

Identify SU(2) with unit quaternions. For a positive spatial link \(e\), \(J_e\) is the sum of the four alternative three-edge transports from its tail to its head around the incident spatial plaquettes. Put
\[
 Y_e=\sqrt\beta\,\mathrm{Im}(U_e\overline{J_e}),\qquad f(y)=y e^{-|y|^2/2}.
\]
Let \(P\) be an orthogonal projection. For each specified link assume every range vector \(v\), with all other slice links fixed, satisfies
\[
 \int f(Y_e)|v|^2\,dU_e=0 \quad\text{almost everywhere in the other links}. \tag{1}
\]
Suppose that for each \(m\), eventually some spatial line segment of bounded length \(L(m)\) contains \(m\) specified parallel links along that line. The location may move. Then
\[
                 \mathrm{Tr}(PA)\longrightarrow0.
\]
A growing run of such links suffices. So does a positive fraction of all spatial links, by averaging over directions and segments of a fixed length for each \(m\).

In particular, take the closed span of \(e^{-\gamma S_{\rm sp}/2}h\) for a common real \(\gamma\) allowed to vary with the box, spatial plaquette action \(S_{\rm sp}\), and arbitrary \(h\) independent of the specified links. It satisfies (1) for every \(\gamma\), including \(\gamma=\beta\). Indeed the conditional weight depends on \(U_e\) only through its real inner product with \(J_e\). Reflection in the line of \(J_e\) preserves that inner product and Haar, and reverses \(Y_e\). At \(J_e=0\) the force vanishes. The same conclusion holds whenever the squared modulus of every range vector has that reflection symmetry. Passing to a closed space is valid by \(L^2\) convergence of vectors and \(L^1\) convergence of their squared moduli.

## Why it works

**CHECKED · 1. A local curl limit.** For clarity choose coordinates \(1,2,3\) spatial and \(4\) temporal. Use the forward-difference exterior derivative \(d\) on oriented cubical cochains on \(\mathbb Z^4\), counting each ordered coordinate set once in increasing order. Its adjoint is \(d^*\). The argument takes fixed finite windows before increasing the number of tested links.

For each vertex \(x\) choose a fixed finite lattice path from an origin, and write \(g_x\) for its transport. Work in the common frame with links \(g_x U_{xi}\bar g_{x+i}\). For every positively oriented face \(p\) based at \(x\) put
\[
 F_p=\sqrt\beta\,\mathrm{Im}(g_x U_p\bar g_x).
\]
These are three real components per face. By [link-band](link-band.md), \(\mathbb E|F_p|^2\le 2(51+12\log\beta/V)\) uniformly. Every fixed transformed link tends to identity in mean square with error \(O(1/\beta)\) in squared distance. Indeed its closed path, inside a fixed box once periods are large, is a product of finitely many conjugated squares or inverses. Commute consecutive coordinate steps across a face and cancel backtracks. Use the triangle inequality and \(|U_p-1|^2=2(1-\mathrm{Re}\,U_p)\).

Extract any subsequential joint weak limit on finite windows by tightness and a diagonal subsequence. Denote it by \(F\) again. It has uniformly bounded second moments. It satisfies \(dF=0\). To see this, expand each transformed plaquette product to first order in the transformed link differences from identity. After multiplying by \(\sqrt\beta\), terms containing two differences tend to zero in \(L^1\) by Cauchy–Schwarz and boundedness of the remaining factors. The linear imaginary term is a curl, including the minus sign for inverses. Apply \(d^2=0\) on each cube.

**CHECKED · 2. Identifying the Gaussian part.** For any finitely supported real vector-valued link cochain \(l\) and bounded smooth cylindrical test \(\phi\) with bounded continuous first derivatives, the limit satisfies
\[
 \mathbb E[\langle F,dl\rangle\phi(F)]=\mathbb E[\partial_{dl}\phi(F)]. \tag{2}
\]
Here is the integration by parts, including the frame dependence. Test a single link \(e=(x,i)\) with a unit imaginary vector \(a\). Use the raw left variation with generator \(\bar g_x a g_x\) and divide its derivative by \(\sqrt\beta\). This vector field is a linear combination of the three Haar divergence-free left multiplication fields. Its coefficients have bounded derivatives for the fixed path, hence its divergence divided by \(\sqrt\beta\) tends uniformly to zero. Differentiating a frame in \(F_p\) contributes a commutator bounded after scaling by a constant times \(|\mathrm{Im}\,U_p|\), tending to zero in \(L^1\). The direct derivative of a face tends to its signed incidence at \(e\) times \(a\), since all the transformed links in this window tend to identity.

The derivative of the negative log weight divided by \(\sqrt\beta\) is the signed sum over the six incident faces of their scaled imaginary parts in the frame at \(x\), dotted with \(a\). This follows by differentiating \(1-\mathrm{Re}\,U_p\) and cycling the product to the varied link, reversing sign for the inverse. Changing the face basepoint conjugates by a fixed short transport in the common frame. Its difference from identity tends to zero in \(L^2\), while the scaled imaginary parts are bounded in \(L^2\). The change therefore costs \(o(1)\) in \(L^1\). Uniform integrability passes this score against bounded tests to the limit. Summing the link identities gives (2).

For \(q=dl\), apply (2) to \(e^{it\langle F,q\rangle}\). The characteristic function solves \(\psi'=-t\|q\|^2\psi\). Thus the exact tests form a centered Gaussian family with covariance the ordinary \(\ell^2\) inner product. Extend this isometry by \(L^2\) completion to the closure of exact tests, with orthogonal projection \(\Pi\) onto that closure. Write \(G(s)\) for this Gaussian variable evaluated at \(\Pi s\). It defines a random cochain by testing unit faces, with \(dG=0\) because \(\Pi d^*=0\) on tests from degree three.

The remainder \(H=F-G\) satisfies \(dH=d^*H=0\) since it vanishes against exact tests. The cubical Hodge Laplacian \(dd^*+d^*d\) is the ordinary componentwise lattice Laplacian, by cancellation of mixed differences. Pair any component of \(H\) with any fixed \(L^2\) random variable in expectation. The result is a bounded harmonic function on the full lattice and hence constant. For a direct proof couple two half-lazy walks from neighbors. Make perpendicular steps together and steps on the differing axis one walk at a time, giving each its usual symmetric lazy law. Their difference is a recurrent lazy one-dimensional walk until they meet. Boundedness gives equality of the neighboring values. Thus \(H\) is spatially constant as an \(L^2\) variable. No assumption of independence or vanishing of this random constant is needed.

**CHECKED · 3. The signed observable.** In the common frame the spatial force is the spatial adjoint curl \(d_{\rm sp}^*F\) up to errors tending to zero in probability by the same basepoint estimate. This kills \(H\). Thus every possible subsequence gives the same finite-dimensional force law. For orientation \(i\le3\), the three color components are independent identical Gaussian processes. The spectral density for each on the full four-dimensional lattice is
\[
 R(k)=\frac{\lambda_s(\lambda_s-\lambda_i)}{\lambda_s+\lambda_4},
 \quad b_j=e^{ik_j}-1,\quad\lambda_j=|b_j|^2,\quad
 \lambda_s=\lambda_1+\lambda_2+\lambda_3 .
\]
Indeed the derivative symbol is exterior multiplication by \(b\). Away from zero the projection onto its range in degree two is \(dd^*/|b|^2\) in symbols, by the wedge and contraction identity. This multiplier gives the closed range projection by truncating frequencies away from zero and approximating by finite tests. The force test has symbol \(b_{\rm sp}\wedge e_i\). Its contraction has squared norm \((\lambda_s-\lambda_i)^2+\lambda_i(\lambda_s-\lambda_i)\), giving the formula.

Let \(C_j=\int R(k)\cos(jk_i)\,d^4k/(2\pi)^4\) on the frequency torus. Then \(C_1<0\). For \(u=\cos k_i,\ B=\lambda_s-\lambda_i,\ Q=\lambda_4\), pair \(u\) with \(-u\). The sum of the two integrands is
\[
 \frac{-4BQ u^2}{(B+Q+2)^2-4u^2},
\]
negative almost everywhere. Also \(C_j\to0\) by integrability.

For successive collinear links \(e,e'\) define the bounded gauge-invariant score
\[
 Z_e=f(Y_e)\cdot\mathrm{Ad}_{U_e} f(Y_{e'}).
\]
In the common frame the intervening link tends to identity. The limiting mean of \(Z_e\) is
\[
 \mu=\frac{3C_1}{((1+C_0)^2-C_1^2)^{5/2}}<0.
\]
Indeed multiplying the Gaussian pair density in each color by \(e^{-(x^2+y^2)/2}\) gives normalization \(\det(I+\Sigma)^{-1/2}\) and cross covariance \(C_1/\det(I+\Sigma)\), with diagonal \(C_0\) and off-diagonal \(C_1\) in \(\Sigma\). Multiply the three normalizations and sum the three equal cross moments. The limiting scores have covariance tending to zero at large separation. Their underlying Gaussian blocks have cross covariances tending to zero and the score is bounded and continuous.

**CHECKED · 4. Separate the two laws.** Choose \(n\) disjoint pairs with second links specified. Taking \(2n\) specified links in a bounded window suffices by selecting alternate ones in order and adjoining predecessors. Under any unit trial vector each score has conditional mean zero given all links except its second link by (1). A spatial square contains no two distinct links on that line. Consequently the other scores are measurable in the conditioning and the scores are orthogonal in trial expectation. Since \(|Z_e|\le1\), the trial probability that their average is at most \(\mu/2\) is at most \(4/(n\mu^2)\).

Under the Wilson law first take the fixed-window limit. The limiting average has mean \(\mu\) and variance tending to zero with \(n\), uniformly in the selected locations. For a fixed separation bound only a bounded number of partners per score are near. All other covariances are uniformly small when the bound is large. For fixed \(n\) there are only finitely many patterns up to translation and direction in the allowed window, and both first and second moments converge. Chebyshev therefore gives arbitrarily small target probability of the complementary event, taking \(n\) large first and then the boxes sufficiently large for that fixed window. No growing-window convergence rate is used. Split \(P\sqrt A\) at the event as in [tilt-window](tilt-window.md). Both terms tend to zero in this order, proving the claim.

## Limits

**ARGUED.** This is a local weak-coupling argument under the stated volume hypothesis. It supplies no error rate in the fixed-window limit and no gap. The analytic passage from the lattice to (2), Gaussian projection and separation are hand arguments. Lean checked the reflection formula, algebra behind the symbol and sign, and scalar variance and rejection implications only. The mechanism also has an abelian version. It detects the short-distance correlations missing from an embedding.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), failed for every scalar spatial Wilson weight with sufficiently many unused links.** A straight coarse grid of stride at least two leaves entire fine lines unused. In the [conditional lift](../coverage/2026-12-23.md) its normalization depends only on the retained products. Hence (1) holds and eventually the mass outside the reference exceeds \(1/3025\). This rules out both proposed comparisons for that family. It does not rule out trial spaces that correlate the omitted forces.
- **ARGUED · next test.** On the linearized slice, require the proposed wave function to reproduce \(C_1\) and the nonconstant Fourier multiplier obtained by integrating \(R\) over \(k_4\). A mismatch in the signed score already suffices for rejection if the trial scores concentrate around a different mean. Matching only the one-face energy leaves this test open.
