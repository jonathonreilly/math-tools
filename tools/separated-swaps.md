---
name: A purity lower bound from separated partial swaps
does: Bounds a full doubling cost using two localized exchanges at different times and single-exchange normalizations.
use_when: Individual partial swap means are tiny and only relative errors after cancellation could be useful.
kind: decay-and-gaps
field: Transfer operators and quantum information
status: conditional
checked: Codex hand derivation. Lean checked the cleared threshold and a counterexample to necessity.
source: https://github.com/jrusakie/erdos-168/blob/85662f47c387be0606e493379952fd5772392279/density.pdf §3, four-corner difference and https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-squarefree.pdf §4, Lemma 5, square of a trial sum. The transfer test below is my derivation, absent from both papers
found: 2026-12-26
---

## Statement

**CHECKED by hand, local extension.** Let \(T\ne0\) be a positive self-adjoint Hilbert–Schmidt operator on a finite tensor product of separable Hilbert spaces. Fix integers \(D\ge3\), \(1\le l<D\). Write \(Z=\operatorname{Tr}T^D,\ R=T^D/Z,\ b=\operatorname{Tr}R^2\), \(U=T\otimes T\). Write \(S_A\) for the swap of factors \(A\) between copies, \(S_\varnothing=I,\ S_{\rm all}=F\). Define
\[
 N(A,C)=\operatorname{Re}\operatorname{Tr}(S_A U^l S_C U^{D-l})/Z^2,\quad
 c_A=N(\varnothing,A)=\operatorname{Tr}(\operatorname{Tr}_{A^c}R)^2 .
\]
Select any nonempty proper sets \(A_i\) and real weights \(\lambda_i\). With
\[
 m=\sum_i\lambda_i(c_{A_i}+c_{A_i^c})/2\ne0,\qquad
 e=\sum_{ij}\lambda_i\lambda_j N(A_i,A_j),
\quad \eta=e/m^2-1
\]
one has \(\eta\ge0,\ b\ge(1-\eta)/(1+\eta)\). In particular **one** set with
\(3001\cdot4 N(A,A)\le3002(c_A+c_{A^c})^2\)
gives \(-\log b\le1/1500\). The unknown full-swap corner never occurs in this hypothesis.

## Why it works

**CHECKED** Use the real Hilbert–Schmidt inner product and put \(Y_A=U^{l/2}S_A U^{(D-l)/2}/Z\). These vectors have Gram matrix \(N\) by cyclicity. For the shortest fractional power use Schatten Hölder, or split at whichever side has exponent at least one. The two extreme vectors have norm one and overlap \(b\), since \(F\) commutes with \(U\) and \(\operatorname{Tr}(F(R\otimes R))=\operatorname{Tr}R^2\), with \(F\) acting on the pair. Contracting only some indices gives the marginal formula. Also \(FY_A=Y_{A^c}\). Therefore
\[
 m^2=\left\langle (Y_\varnothing+Y_{\rm all})/2,\sum_i\lambda_iY_{A_i}\right\rangle^2
 \le (1+b)e/2 .
\]
Averaging each trial with its complement keeps \(m\) and cannot increase \(e\). For one set this replaces \(N(A,A)\) by \((N(A,A)+N(A,A^c))/2\). For \(\eta\le1/3001\), \(b\ge1500/1501\). Use \(\log(1+t)\le t\).

**CHECKED · A local sufficient condition.** Suppose now \(c_A=c_{A^c}\) by symmetry and all entries used below are strictly positive, as for a strictly positive real integral kernel on product coordinates. Order disjoint blocks filling just \(A\), with prefixes \(A_0=\varnothing,\ldots,A_n=A\). Write \(L_{ij}=\log N(A_i,A_j)\). Then
\[
 \log(1+\eta)=
 \sum_{i,j=1}^n
 (L_{ij}-L_{i-1,j}-L_{i,j-1}+L_{i-1,j-1})
\]
for the one-set test. This follows by telescoping with \(L_{00}=0\). The two separate seam costs disappear. It suffices to upper-bound this signed sum by \(\log(3002/3001)\). In particular a uniform bound on each **row sum** by that budget divided by \(n\) works. Bounds on unnormalized entries generally lose all accuracy.

## Limits

**CHECKED by a direct computation.** For equal subsystem sizes at least \(q+1\), let \(g=q^{-1/2}\sum_{i=1}^q |ii\rangle,\ h=|00\rangle\), \(R=(1-t)|g\rangle\langle g|+t|h\rangle\langle h|\), \(0\le t\le1\), \(T=R^{1/D}\). Take \(A\) one subsystem. Compressing \(S_A\) to the four supported pair vectors gives diagonal \(1/q,0,0,1\) in order \(gg,gh,hg,hh\). Thus
\[
 b=(1-t)^2+t^2,\quad c_A=c_{A^c}=(1-t)^2/q+t^2,\quad
 N(A,A)=(1-t)^2/q^2+t^2 .
\]
At \(t=0\) the criterion is exact for arbitrarily small \(c_A\). At \(t=1/q\), \(b\to1\) yet \(\eta\to1\) for the one-set test. A small exceptional sector can dominate the second moment. Even averaging the two complements fails here. The test is sufficient only. [Separate.lean](../work/2026-12-23/b02/Separate.lean) checks the cleared implication from the Gram inequality, the weights for doubling and the example at \(q=4096,\ t=1/q\), where \(b>1500/1501\) but \(\eta>0.99\).

**CHECKED by hand · U(1) negative control.** Use Haar probability, positive oriented links, Wilson face cost \(1-\cos\theta\) and \(\beta\ge1\) on periodic four-dimensional rectangles of volume \(V\) with all lengths at least three. Here the transfer is positive since \(e^{\beta\cos t}\) has nonnegative Fourier coefficients by expanding the exponentials in \(e^{\pm it}\), followed by the same gauge projection as in [crossing-purity](crossing-purity.md). For any one-axis doubling,
\[
 b\le (e^{96}\pi^6)^V\beta^{-3/2},\qquad
 \eta\ge (1-b)/(1+b).
\]
In particular every nonzero-mean trial fails at sufficiently large \(\beta\) for fixed rectangles, even for \(V=o(\log\beta)\).

To check the exponent, the real linear map from link angles to curls has rank \(r=3V-3\). Its kernel has the \(V-1\) vertex gradients and four period directions. Vanishing curl makes a period independent of transverse position. Subtract a constant on links wrapping around each axis to kill its period. The remaining path sums are independent of path by commuting perpendicular steps, cancelling reversals and deleting whole periods. They give a vertex potential. Choose \(r\) independent rows of the integer curl matrix. The corresponding torus homomorphism is onto by real rank, so these plaquette angles alone have product Haar law under unweighted links. Drop the other weights and use \(1-\cos t\ge2t^2/\pi^2\) on \([-\pi,\pi]\). A Gaussian integral gives \(Z_V\le\beta^{-r/2}\).

For a lower bound, first gauge a nonwrapping spanning tree to zero. Condition on the tree values, so the remaining translated links are independent Haar. On each axis use the uniform shift of all its wrapping links to set one of them to zero. This preserves all curls and again leaves the rest Haar by conditioning. Restrict the remaining \(r\) angles to \(|t|\le\beta^{-1/2}\), costing \((\pi\sqrt\beta)^{-r}\). Each of \(6V\) faces costs at most eight in the exponent. Thus \(Z_V\ge e^{-48V}(\pi\sqrt\beta)^{-r}\). Divide the upper bound for the doubled rectangle by this lower bound squared. This control rejects a group-blind all-box claim. It loses an exponential in volume and cannot decide the fixed-physical-scale question.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED open. For each successive Wilson rectangle use \(l=\lfloor D/2\rfloor\) with \(D\) the direction about to double. When a transverse length is even, cut by the origins of oriented links in half its layers. Translation then exchanges the parts. Otherwise use both \(c\)'s explicitly. Test the **relative** two-insertion error. The [forest bound](crossing-purity.md) makes a fixed absolute error useless. A lower bound violating the displayed one-set inequality kills that trial. A bound unchanged for weak four-dimensional U(1) requires scrutiny. No Wilson bound on the signed sum is known here. The four sufficient costs total at most \((8+4+2+1)/1500=1/100\).
- Many-body thermal states (2026-12-26) — ARGUED. Use the same test when entanglement across a spatial division obscures the purity of the whole thermal state. Check the exceptional-sector example before treating it as a necessary diagnostic.
