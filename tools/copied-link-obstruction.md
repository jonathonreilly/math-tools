---
name: A gauge obstruction to assembling a larger torus from copied links
does: Force an area cost in relative entropy or in repaired links by encoding jumps of the sample labels along disjoint paths.
use_when: Whole links are selected from independently gauged copies using gauge-invariant observations and a small repair is proposed.
kind: counterexample
field: Lattice gauge theory, adapted from statistical mechanics
status: proved
checked: Codex supplied a hand proof and kernel-checked strip telescoping, code tree budgets and selected inequalities in work/Seam.lean
source: https://mathpreprints.org/MGTJT.GJFMH/v2.pdf §§3.2–4, pp. 7–11, inspiration for the copy rule only. Wilson result derived here
found: 2026-12-26
---

## Statement

**CHECKED here by hand. The Wilson claim is original to this entry.** Write \(\mu_L\) for the periodic four-dimensional SU(2) link law on side \(L\), Haar probability per positive link, density \(Z_L^{-1}\exp(-\beta\sum_p d_p)\), \(d_p=1-\frac12\operatorname{Re\,tr}U_p\) for one face per site and unordered axis pair. Let \(D\ge3\) be an integer, \(N=2D,\ V=N^4\).

Draw independent \(\mu_D\) samples (finitely or countably many). Label every positive link \((x,i)\) of the \(N\)-torus by a sample number, possibly using the data and auxiliary randomness. Require the conditional distribution of the labels given the samples to be invariant under independent local gauge transformations of the samples. Copy that sample's link at \((x\bmod D,i)\) unchanged. Now allow **arbitrary** postprocessing. Write \(M\) for the number of positive links whose final matrix differs from the copied one, \(Q\) for the final law. Then
\[
 \boxed{\quad D_{\rm KL}(Q\Vert\mu_N)
 \ \ge\ \frac{\beta N^3}{3}-\left(\frac{31\beta}{12}+8\right)E M
       \quad(\beta\ge2048).\quad}
\]
Thus unmodified copying costs at least \(\beta N^3/3\). Any repair attaining relative entropy at most \(1/100\) must change **more than \(N^3/8\) links in expectation**. The constants are deliberately coarse.

PROVED by the source in a different model. Proposition 4.2 assembles a competitor using the first independent realization whose selected region covers a block. The source also repairs hard-core collisions. Only the uncorrected copy operation is tested here.

## Why it works

**CHECKED 1 · Paths that locate their own witnesses.** If \(Q\) is not absolutely continuous with respect to \(\mu_N\) the assertion is immediate. Otherwise two distinct final links cannot coincide exactly with positive probability, since the target has a density relative to product Haar. Use just the label \(l(x)\) on the outgoing first link at each vertex. Form the set of lattice edges whose endpoints have different \(l\). Join two such edges if they belong to one square. Fix an order on all \(8N^3\) paths obtained by cutting every axial line in each of the four directions into the two halves from coordinate \(0\) to \(D\) and from \(D\) to \(N\). These paths are edge-disjoint.

Take the first path neither skipped nor touched along an edge by a previously selected component. Call its endpoints \(o,z\).

* If \(l(o)=l(z)\), skip this path. Their first links were copied from the very same source position. At least one was changed. Each vertex is an endpoint at most eight times, so the total skip count \(q\) is at most \(8M\).
* Otherwise take the integer gradient of \(f(x)=1_{\{l(x)=l(o)\}}\). Restricted to any one component above it still has circulation zero around every square, since all nonzero terms on that square belong to one component. The path sum is nonzero. Choose a whole component \(W\) with nonzero restricted path sum, breaking ties deterministically. It is new, since the path misses all earlier ones.

Repeat until all paths are covered or skipped. Write \(s\) for the total size of the selected components. Every covered path uses a distinct edge, so \(s+q\ge8N^3\). Crucially, a decoder knowing only the skips and earlier components knows the next path.

For a component of size \(m\ge D\) use a root on its path. For \(m<D\), one of the first \(m\) positive translates of the path in a fixed transverse direction misses \(W\), since these paths and the original are edge-disjoint. Sum the square identities on the strip. One of the two length-at-most-\(m\) connectors starting at \(o,z\) meets \(W\). In either case a root edge is among at most \(3(m+1)\) specified edges. This avoids a volume factor even for a small component.

**CHECKED 2 · From edges to plaquettes.** A selected edge from \(x\) in direction \(j\ne1\) forces mixed labels on face \((1,j)\) at \(x\). For \(j=1\) at least one of the \((1,2)\) faces at \(x,x+e_1\) is mixed. They share a link and if both were pure their first-link labels would agree. Choose one mixed face per edge by a fixed tie rule. Write \(B\) for all distinct selected faces and \(b=|B|\). A face has at most three preimages across all components, so \(s/3\le b\le s\). Each edge has at most 18 neighbors (six squares, three others per square). A depth-first walk of a spanning tree, the root and one bit per edge encode one component with its choices. Thus there are at most
\[
 3(m+1)18^{2(m-1)}2^m\le1296^m
\]
possibilities of size \(m\) at a step. Give a skip weight \(1/2\) and each listed choice weight \(5184^{-m}\). Outgoing weights sum to at most \(1/2+\sum_{m\ge1}4^{-m}<1\). The stopping rule is determined by the recorded choices alone. By induction the product weights \(w_c=2^{-q_c}5184^{-s_c}\) of the full certificates sum to at most one. No sample numbers need to be transmitted.

Conditional on the labels, every mixed face **before repairs** has mean \(d_p=1\). Indeed a nonempty proper subset of its four links from one sample has an endpoint incident to exactly one such link in that face, since reduction modulo \(D\) preserves the four distinct corners. Gauge multiplication by the central element \(-I\) at that vertex in that sample negates the face trace. The conditional law is invariant. The certificate uses labels alone. Each changed link touches six faces and \(0\le d_p\le2\). Thus, even with adaptive repairs, the final faces satisfy
\[
 E\sum_{p\in B}d_p\ \ge\ E b -12 E M.
\]

**CHECKED 3 · Uniform exponential moment under the target.** Give each elementary 4-cube \(c\) weight \(w_c=\frac14\sum_{p\subset c}d_p\). Every plaquette belongs to four cubes. For any cube set \(A\), let \(Z(A)\) omit those cube energies from the action. Then
\[
 \log Z(A)-\log Z_N\le |A|\ell,\qquad \ell=-V^{-1}\log Z_N .
\]
Here is a direct reflection proof. Maximize the difference of the two sides over sets, breaking ties by the least number of disagreeing neighboring cube pairs. Reflect through two opposite site planes in one axis. For fixed links in the planes, the two half integrals multiply, since every cube lies in one closed half. Reflection reverses the normal links with inversion and preserves Haar and the real trace. Cauchy–Schwarz bounds \(Z(A)^2\) by the product for the two sets obtained by copying one half across in each direction. The two new sizes add to \(2|A|\), so both sets also maximize. If a disagreeing adjacent pair crosses the plane, the new sets have zero disagreements across the cuts and twice the old total of interior disagreements between them. One improves the tie break. Every adjacent pair admits such a plane because \(N\) is even. Constant sets give zero.

Choose one incident cube per selected face. Positivity and \(|A|\le b\) give
\[
 \log E_{\mu_N}\exp\left(\tfrac\beta4\sum_{p\in B}d_p\right)\le b\ell.
\]
For \(\beta\ge1\), restrict each link to angular distance at most \(\beta^{-1/2}\) from the identity on the unit three-sphere. Its mass is at least \(\beta^{-3/2}/64\) by integrating \((2/\pi)\sin^2 t\) with \(\sin t\ge 2t/\pi\). The chord length of a product is at most the sum of the four chord lengths, so \(d_p\le8/\beta\). Four links and six faces per site give
\(\ell\le48+4\log64+6\log\beta\).

**CHECKED 4 · Charge the choice once.** First take \(M=0\), hence \(q=0\) almost surely. For a fixed certificate \(c\) of positive probability the entropy variational inequality with the displayed test gives \(D_{\rm KL}(Q_c\Vert\mu_N)\ge b_c(\beta/4-\ell)\) for the conditional law. This follows also by nonnegativity of entropy relative to the exponentially tilted target. Averaging loses at most the Shannon entropy of the certificate by the chain rule. Its entropy is at most \(E[-\log w_c]=(\log5184)E s\) by normalizing the weights. Therefore
\[
 D_{\rm KL}(Q\Vert\mu_N)
 \ge(\beta/4-\ell-3\log5184)\,E b .
\]
For \(\beta\ge2048\), \(\log\beta\le\beta/128\) by differentiation and the endpoint. Thus \(\ell+3\log5184\le72+6\beta/128+36\le\beta/8\). Since \(b\ge8N^3/3\), this gives \(\beta N^3/3\).

**CHECKED 5 · A second cost calculation that also tests repairs.** For the final law write
\[
 L_N=V^{-1}\log[Z_N(\beta/4)/Z_N(\beta)],\qquad
 F(U)=\max_c\left\{\tfrac{3\beta}{16}\sum_{p\in B_c}d_p(U)-b_cL_N+\log w_c\right\}.
\]
The same reflection argument, this time lowering the cube couplings to \(\beta/4\) instead of zero, gives \(E_{\mu_N}e^F\le1\) by bounding the maximum by the sum after exponentiation. No choice needs to be observable from the finished links. Testing \(F\) itself gives
\[
 D_{\rm KL}(Q\Vert\mu_N)\ge
 \tfrac{3\beta}{16} E\sum_{p\in B}d_p-(L_N+3\log5184)E b -(\log2) E q .
\]
This avoids the conditional entropy calculation. To control the ratio at \(\beta\ge1\), fix a spanning tree to the identity in the denominator. Root it and use successive products of tree links as vertex gauge variables. Conditional on these links, left and right Haar invariance leave the other links independent Haar before weighting. Restrict those \(3V+1\) links to angular radius \(1/(2\sqrt\beta)\). This gives
\[
 Z_N(\beta)\ge e^{-12V}(\beta^{-3/2}/512)^{3V+1}.
\]
For the numerator drop all but temporal plaquettes between slices \(0,1,\ldots,N-1\), omitting the wrap. Hold time links fixed. Integrate spatial links from the last slice backwards. Each outgoing spatial link then occurs in just one retained face, so each of \(3V(1-1/N)\) integrations costs
\[
 \frac2\pi\int_0^\pi \sin^2 t\,e^{-\beta(1-\cos t)/4}\,dt
 \le \sqrt2\,\pi^{5/2}\beta^{-3/2} <32\beta^{-3/2}.
\]
Use \(\sin t\le t,\ 1-\cos t\ge2t^2/\pi^2\). Consequently
\[
 L_N\le 12+(3+1/V)\log512+3(1-1/N)\log32+
 \tfrac32(3/N+1/V)\log\beta
 \le57+\log\beta
\]
since \(N\ge6\). Use \(93+\log\beta\le\beta/16\) for \(\beta\ge2048\), step 2 for the final cost, \(3b+q\ge8N^3\) and \(q\le8M\). This gives
\[
 D_{\rm KL}(Q\Vert\mu_N)\ge \tfrac{\beta}{8}E b-(9\beta/4+8)E M
 \ge \tfrac{\beta N^3}{3}-(31\beta/12+8)E M.
\]
At \(E M\le N^3/8\) this is at least \((\beta/96-1)N^3>1/100\).

If also \(N\ge\log\beta\), the penultimate bound for \(L_N\) gives \(L_N\le63\). **When the copied endpoint labels are distinct on each path**, \(q=0\). Any repair attaining relative entropy at most \(1/100\) in this case must satisfy
\[
 \frac{E\sum_{p\in B}d_p}{E b}\le \frac{16(63+36+1/100)}{3\beta}<\frac{529}{\beta}.
\]
This is a necessary test on the chosen faces. It is not a sufficient condition for small relative entropy.

## Limits

CHECKED scope. The strip identity, an arithmetic factor in the count, leaf budget for a finite tree, geometric sum and selected cleared scalar inequalities are kernel-checked in work/Seam.lean. The graph selection, gauge symmetry, integrals, entropy argument and logarithm estimates are hand proofs. Gauge fixing before selection and copying coarse observables can fall outside the hypotheses. Rotating frames or resampling collars on enough links evades the count test. The proof would also work with compact U(1) after changing the small-ball exponents and constants. This is a limitation on a trial law, with no inference of confinement.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED Failed for raw copying. For the Gibbs variational upper bound \(U=16\log Z_D+\beta E_Q\sum d_p-S(Q)\), with entropy relative to Haar, \(U-(16\log Z_D-\log Z_N)=D_{\rm KL}(Q\Vert\mu_N)\). Under the usual positive rectangular transfer hypothesis the defect is nonnegative by \(\operatorname{Tr}A^2\le(\operatorname{Tr}A)^2\) at each doubling. Thus this entire trial family fails the 0.01 test. It gives no lower bound of order \(\beta\) on the defect itself. For a repaired competitor first test whether mixed conditional face traces remain zero. If so and the same certificate applies, the obstruction persists.
