---
name: Buffered pinning by two resolvent tests
does: Choose a component of a residue mixture while charging the increase in positive trace to one rooted spectral moment.
use_when: A stable polynomial is conditioned at one site, leaving its deletion polynomial fixed.
kind: bound
field: Spectral theory and operator paving
status: proved
checked: Codex rederived the Schur tests and a smaller buffer by hand below. The improved bound is separate from the paper.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Approximation-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §3.4 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026/Quadratic-Strong-Operator-Paving-over-Arbitrary-Maximal-Abelian-Subalgebras-September-25-2026.pdf §§4.2–4.4
found: 2026-12-22
---

## Statement

Let \(\Lambda=\operatorname{diag}(\lambda_j)\) be any finite real diagonal matrix, \(a>0\), and
\[
 H(a,g)=\begin{pmatrix}-a&g^*\\g&\Lambda\end{pmatrix},
\quad m=(H(a,g)_+)_{00},\quad
 d(a,g)=\operatorname{Tr}H(a,g)_+-\operatorname{Tr}\Lambda_+ .
\]
The subscript \(+\) on an operator denotes its positive part. Suppose finitely many \(g_i\) with probabilities \(t_i\) have \(\sum_i t_i|(g_i)_j|^2=|g_j|^2\) for each \(j\). Ignore zero-probability choices.

**PROVED** in the first paper with universal \(K,C\). Some \(i\) has
\[
 d(Ka,g_i)-d(a,g)\le C m .
\]
The second paper proves \(K=80,C=24\) for the uniform color options. Its argument uses only the residue averages. The linear coefficient one on the old cost matters in a long sequence of pins.

**ARGUED — strengthening derived here, checked by hand.** The displayed general finite mixture permits \(K=8,C=19\), without splitting into large and small \(m\).

## Why it works

For the polynomial application write an interlacing quotient as
\(P/Q=z+a-\sum_j |g_j|^2/(z-\lambda_j)\), where \(Q=\det(z-\Lambda)\). Keep even zero residues at canceled poles. Schur complementation gives \(P=\det(z-H)\), \(Q/P\) the root resolvent, and \(d\) the difference of sums of positive roots. Conditioning averages residues when \(Q\) is unchanged. In the first paper \(d\) is also the length on the positive axis where this quotient is negative. It controls that length by separating near and far poles and using Boole's level-set formula. The second paper separates the positive and nonpositive deletion spaces instead.

**CHECKED** derivation of the smaller buffer. Write \(H=B-C\) for its positive and negative parts. Use \(P,N\) as subscripts for restrictions to \(\lambda_j>0,\lambda_j\le0\). Put \(e=\operatorname{Tr} C_{PP},\ f=\operatorname{Tr} B_{NN}\). Then
\[
 B_{00}=m,\quad C_{00}=m+a,\quad d=m+e+f .
\]
For a positive block matrix the first coupling column times its adjoint is bounded by the first diagonal times the remaining block (quadratic Cauchy–Schwarz). Apply this to both parts and bound the square of a difference by twice the sum of squares. With \(b=4m+2a\),
\[
 g_Pg_P^*\le2m\Lambda_P+bC_{PP},\qquad
 g_Ng_N^*\le2(m+a)|\Lambda_N|+bB_{NN}
 \le b(|\Lambda_N|+fI).
\]
Conjugate by inverse square roots of \(2bI+\Lambda_P\) and \(fI+|\Lambda_N|\) respectively. The left norms are rank-one sums. Thus
\[
 \sum_P |g_j|^2/(2b+\lambda_j)\le2m+e/2,\qquad
 \sum_N |g_j|^2/(f+|\lambda_j|)\le b .
\]
Zero denominators have zero coupling by the matrix inequality, hence also for every supported option. Omit them. By averaging, each test exceeds twice its bound with probability strictly less than \(1/2\) (a zero mean forces zero). Choose an option passing both.

Use two arrows, each with first entry \(-2b\), one per deletion space. The positive side has exactly one negative eigenvalue \(-L\) with \(L\ge2b\). Its positive-trace increment is \(L-2b=\sum_P|(g_i)_j|^2/(L+\lambda_j)\le4m+e\). The nonpositive side has at most one positive eigenvalue. A root \(s>f\) would require \(\sum_N|(g_i)_j|^2/(s+|\lambda_j|)=s+2b>2b\), impossible. Adding the two arrows after extension by zero gives first entry \(-4b\). Positive trace is subadditive by its variational formula \(\sup_{0\le R\le I}\operatorname{Tr}(RH)\). Moving that entry back to \(-8a\) costs at most \(4b-8a=16m\). Hence \(d(8a,g_i)\le20m+e+f=d+19m\).

## Limits

This is one scalar site with a common deletion spectrum. **CHECKED — failure at \(K=1\).** Set \(a=1,\Lambda=t\operatorname{diag}(-1,1)\), \(t\downarrow0\). Take equally likely couplings \(\sqrt t(\sqrt2,0)\) and \(\sqrt t(0,1)\), with parent \(\sqrt t(1,1/\sqrt2)\). For each \(g=\sqrt t\,v\), one eigenvalue tends to \(-1\). The other two divided by \(t\) tend to the eigenvalues of \(\operatorname{diag}(-1,1)+vv^*\) by eliminating the first entry at energy \(tz\), which replaces \(vv^*\) by \(vv^*/(1+tz)\). Both child increments divided by \(t\) tend to 1. The parent tends to \((\sqrt{17}-1)/4<1\) in the same units. Its positive eigenvector has first coordinate \(O(\sqrt t)\) by the first row, hence \(m=O(t^2)\). No fixed \(C\) works without a buffer in the general mixture. I did not check all infinite measured-graph limits.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), worth a finite test.** Try eliminating a single channel of a shifted vacuum-subtracted transfer matrix. Check that candidate conditionings leave exactly the same deleted block and average squared couplings, and that the increased penalty can be absorbed at fixed physical time. A change in the complementary block or an artificial mass term kills this application. The lemma alone would apply equally to U(1).
