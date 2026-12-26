---
name: Charge amplitude increments to the actual boundary law
does: Turn local second moments of conditional amplitude ratios into a purity bound with no product of worst-case losses, and test them by SU(2) commutators.
use_when: A positive kernel is exposed in stages and the square of its amplitude supplies the physical sampling law.
kind: decay-and-gaps
field: Probability and compact group harmonic analysis
status: conditional
checked: CHECKED by Codex by conditional expectations and Fourier analysis. Lean verifies the finite variance and budget algebra. The Wilson representation is open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §§3–4, common reference under selection, inspiration only | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Logarithmic-Independence-Bound-for-Clique-Free-Graphs-September-25-2026/paper.pdf §4, averaged increments, inspiration only. Extension below is separate. See also LIBRARY slice-affinity.md, staple-commutator.md and line-holonomy.md.
found: 2026-12-26
---

## Statement

**CHECKED — conditional extension.** Let \(K(x,y)\ge0\) be a nonzero square-integrable kernel with reference probability measures \(dx,dy\) on standard Borel spaces. Put \(Z=\int K^2\) and draw \((X,Y)\) with density \(K^2/Z\). Fix one probability \(Q(dy)=q(y)dy\), \(q>0\) almost everywhere, independent of \(x\). Reveal \(Y\) in finitely many stages with sigma fields \(\mathcal F_0\subset\cdots\subset\mathcal F_N\), starting trivial and ending with all information. For each row work under \(Q\) and put
\[
 M_i=E_Q[K(x,Y)/\sqrt{q(Y)}\mid\mathcal F_i],\quad
 f_i=M_i/M_{i-1},\quad v_i=E_Q[(f_i-1)^2\mid\mathcal F_{i-1}].
\]
Use \(f_i=1\) at zero parents. Let \(V_i\ge v_i\) be any bound depending only on \(x\) and the preceding observations. Permit \(V_i=\infty\) at cost one. Then
\[
 B=\sum_{i=1}^N E_{X,Y}\frac{V_i}{1+V_i}
 \quad\Longrightarrow\quad
 \frac{\operatorname{Tr}((KK^*)^2)}{Z^2}\ge(1-B)_+^2.
\]
The expectation defining \(B\) uses **the actual pair sampled from the squared kernel**. The factors \(f_i\) use the conditional **amplitude** with the unseen variables integrated out under \(Q\). Replacing it by a marginal of \(K^2\) changes the comparison.

## Why it works

Write \(H=E_Q[M_N^2\mid\mathcal F_{i-1}]\). The energy increment at that prefix is
\[
 E_Q[M_i^2\mid\mathcal F_{i-1}]-M_{i-1}^2=M_{i-1}^2 v_i
 \le H\,\frac{V_i}{1+V_i},
\]
since \(H\ge M_{i-1}^2(1+v_i)\). Summing and integrating under \(dx\,dQ/Z\) replaces \(H\) by \(M_N^2\) against each prefix test. The left side becomes \(1-\|K\sqrt q\|^2/Z\). The largest squared singular value dominates \(\|K\sqrt q\|^2\), which gives the stated purity. The finite conditional identity, one-level charge, telescoping and numerical budgets are [kernel-checked](../work/openai/b30/Charge.lean) with output. The measure and operator arguments are by hand.

**CHECKED — choice of reference.** Let \(R\) denote the purity above, \(C(y,z)=\int K(x,y)K(x,z)\,dx\) and \(J(q)=\|K\sqrt q\|^2/Z\). The actual one-slice marginal \(q_*(y)=C(y,y)/Z\) satisfies
\[
 J(q_*)^2\le R\le J(q_*).
\]
Ignore zero columns. Indeed \(0\le C(y,z)\le H(y,z):=\sqrt{C(y,y)C(z,z)}\). Integrating \(C^2\le CH\) gives the right inequality. Cauchy–Schwarz with \(\int H^2=Z^2\) gives the left. Thus a small purity loss forces a small loss for this reference. Bounding its sum of local charges can still cost more. For any reference and any event \(A\) on the second face,
\[
 J(q)\le 2[Q(A)+\Pr(Y\notin A)].
\]
Split the row affinity at \(A\). Cauchy–Schwarz bounds the squares of the two pieces by \(Q(A)\) and \(\Pr(Y\notin A\mid X=x)\) respectively. Square their sum and average. [Reference.lean](../work/openai/b30/Reference.lean) and output check the cleared finite Gram inequalities and the last scalar step.

**CHECKED — a nonabelian sufficient condition.** Suppose at a prefix \(f_i=F(g)\) where \(g\) is Haar on SU(2) under the next conditional reference draw. The whole factor must be a function of \(g\). Let \(F\) be the density of the product of \(h\ge1\) commutators \([U_j,W_j]=U_jW_jU_j^{-1}W_j^{-1}\) of \(2h\) independent Haar variables, followed by an independent arbitrary group element. The last law can depend on the prefix and \(x\). It suffices more generally that every nontrivial Fourier block of \(F\) in dimension \(d\) have operator norm at most \(d^{-2h}\).

**CITED** Schur orthogonality, Peter–Weyl and the SU(2) classification with one irreducible per dimension. **CHECKED** for a single pair, averaging over \(U\) leaves \(\chi_d(W)\rho_d(W)^{-1}/d\), averaging over \(W\) gives \(I/d^2\). Multiply over pairs. Parseval with the Hilbert–Schmidt norm and the integral test give
\[
 v_i=\int (F-1)^2=\sum_{d\ge2}d\|\widehat F(d)\|_{HS}^2
 \le\sum_{d\ge2}d^{2-4h}
 \le 2^{2-4h}\left(1+\frac{2}{4h-3}\right).
\]
Square summability also proves existence of the stated density by Fourier uniqueness. Four stages at \(h=4\), or 64 at \(h=5\), cost at most \(1/3001\) in total. A failed prefix hypothesis can be charged by its actual probability, leaving only the unused budget for such failures.

## Limits

**CHECKED — sharp one-stage distinction.** On Haar SU(2) use the convolution kernel \(K(x,y)=F(x^{-1}y)\) with no extra noise. For \(1\le h\le3\), the constant singular value is one and the four entries of the dimension-two block contribute \(4\cdot2^{-4h}\) to \(Z\). Hence purity is at most \(1/Z\le1024/1025<1500/1501\). At \(h=4\) the one-stage estimate gives \(B\le15/(13\cdot2^{14})<1/4000\), so purity exceeds \(1500/1501\). For the multistage box budget use \(-2\log(1-B)\le2B/(1-B)\) directly.

On U(1) the same commutator product is the identity. Follow it by independent noise of density \(1+\cos\theta\). The eigenvalues of the resulting convolution are \(1,1/2,1/2\) and zeros, giving purity \(1/2\) for every \(h\). The SU(2) bound tolerates arbitrary independent final noise.

## Tried on

- **CHECKED — Wilson SU(2) (2026-12-26), product Haar fails uniformly.** On any periodic four-dimensional rectangle with all sides at least three, use the standard glued half-slab law \(K^2/Z\) at even time length. The second face then has the Wilson slice marginal. Write \(S=\sum_p(1-\tfrac12\operatorname{Re}\operatorname{tr}U_p)\), \(V\) for the number of sites, \(b_\delta>0\) for the Haar probability of a quaternion chord ball of radius \(\delta\) about one. If every link lies in that ball then every plaquette is within \(4\delta\) of one, so \(S\le48V\delta^2\). Thus \(Z_\beta\ge b_\delta^{4V}\exp(-48\beta V\delta^2)\). Nonnegative relative entropy of the Wilson law against product Haar gives
  \[
  E_\beta S/V\le-\log Z_\beta/(\beta V)
  \le48\delta^2+4\log(1/b_\delta)/\beta .
  \]
  By translation invariance each fixed orientation contributes \(V\) equal expectations of nonnegative terms. For a single spatial plaquette in the face take \(A=\{1-\tfrac12\operatorname{Re}\operatorname{tr}U_p\le\eta\}\). At fixed \(\eta>0\) the actual complement probability vanishes uniformly by Markov, first taking \(\beta\to\infty\), then \(\delta\downarrow0\). Under product Haar the plaquette is Haar, so \(Q(A)\to0\) as \(\eta\downarrow0\). Hence \(J(1)\to0\) and the required small charge is impossible. This rejects the reference even for very high purity. The argument does not reject \(q_*\).
- **ARGUED — Yang–Mills (2026-12-26), open.** Use the [four rectangular transfers](gated-slab.md) with \(B\le1/3001\) on each. Try a boundary reference incorporating the common spatial action. At the first reveal carrying a gauge-invariant loop, check the full conditional amplitude after integrating spectators. A dimension-two coefficient of norm \(>1/256\) rejects the \(h=4\) hypothesis. A dependence outside the proposed group coordinate rejects the factorization even when that coefficient is small. Test the direct variance before imposing all Fourier bounds. Mere gauge averaging leaves invariant observables unchanged. No such Wilson factorization or variance budget has been obtained, and a growing number of stages at fixed cost need not be summable.
- **ARGUED — compact group random walks.** For words with dependent letters, test the Fourier norm bound before importing independent commutator counts. Repeating the same pair destroys the product argument.
