---
name: Quadratic tilting of Gaussian cascades
does: Evaluates a quadratic change of hierarchical Gaussian weights and recovers independent Gaussian increments with a new resolvent.
use_when: A cavity argument produces a noncommuting quadratic correction and a residual Gaussian at each sampling visit.
kind: algebraic
field: Spin glasses
status: proved
checked: CHECKED by Codex by matrix factorization, positivity along the interpolation and both constant-path limits. Poisson marking used as given.
source: https://github.com/openai/math/blob/25d68c071b/preprints/All-temperature-pressure-for-orthogonally-invariant-Ising-spin-glasses-September-25-2026/paper.pdf §§2 and 6, marked cascade recursion and quadratic tilt
found: 2026-12-22
---

## Statement

**PROVED.** Let \(p\) take nondecreasing values \(0\le p_0\le\cdots\le p_{k-1}\le1\) on successive intervals of lengths \(w_i>0\) summing to one. Put \(\zeta_i=\sum_{j<i} w_j,\ p_{-1}=0,\ p_k=1\) and
\(D(r)=1-r-\int_0^1(p(s)-r)_+ds\).
For a finite probability law \(\sum_a\rho_a\delta_{\lambda_a}\), all masses positive, define \(b(x)>\lambda_+=\max\lambda_a\) by \(\sum\rho_a/(b(x)-\lambda_a)=x\) for \(0<x\le1\). Take real symmetric \(d\times d\) matrices \(A_0,A\le\lambda_+ I\), \(K=A-A_0,\ H(x)=(b(x)I-A_0)^{-1},\ H(0)=0\).

Construct a tree with independent Poisson child weights of intensity \(\zeta_i v^{-1-\zeta_i}dv\) at depth \(i=1,\ldots,k-1\). Normalize products along leaves to sum to one. For \(k=1\) use one leaf. Add independent centered Gaussian increments along each path with covariances
\[
 \Sigma_i=\int_{p_{i-1}}^{p_i} H'(D(r))\,dr,\qquad i=0,\ldots,k.
\]
Level zero is shared and level \(k\) is integrated afresh per visit. Increments are independent of the tree. Let \(Y\) denote their sum. Multiply each mass by the residual expectation of \(\exp(Y^TKY/2)\), summing to \(Z\). Then \(0<Z<\infty\) almost surely, \(\log Z\) is integrable, and
\[
 E\log Z=-\tfrac12\int_0^1(\log\det(I-H(x)K))'\big|_{x=D(r)}\,dr.
\]
After normalizing and relabeling, the tree weights have their original law. Terminal samples with the residual also tilted have the same independent-increment representation, independent of the unmarked tree, replacing \(H\) by \((bI-A)^{-1}\) extended by zero.

## Why it works

**PROVED, CHECKED.** Put \(H_i=H(D(p_i)), J_i=(I-H_iK)^{-1}, K_i=KJ_i\). For \(i>0\), \(D'=-\zeta_i\) between successive values and \(\Delta_i=\zeta_i\Sigma_i=H_{i-1}-H_i\). Thus
\[
 I-\Delta_i K_i=(I-H_{i-1}K)J_i.
\]
Along \(S=H_i+t\Delta_i\) the matrix \(S^{-1}-K\) is positive whenever \(S\ne0\), by order reversal and \(b>\lambda_+\). Continuity from \(t=0\) therefore keeps the symmetric Gaussian precision \(I-t\zeta_i\Sigma_i^{1/2}K_i\Sigma_i^{1/2}\) positive even for singular increments.

Poisson marking (§2) takes log-exponential averages with powers \(\zeta_i\), including 1 at the residual. Gaussian integration produces \(K_{i-1}\) and the log determinant ratio divided by \(-2\zeta_i\). At the root take ordinary expectation, adding \(\operatorname{tr}(\Sigma_0K_0)/2\). Changing variables gives the integral. For the tilted running sum \(Y_i\), \(J_iY_i\) has independent innovations with covariances \(J_{i-1}\Sigma_iJ_i^T\). Subtract the two resolvents at consecutive levels to obtain the new increments. The root uses \(J_0\Sigma_0J_0^T\), and \(J_k=I\).

## Limits

The exponent at the root is zero. At \(p\equiv1\) only the root survives and the answer is \(\operatorname{tr}K/2\). At \(p\equiv0\) the answer is \(-\log\det(I-H(1)K)/2\). Treating repeated visits to a leaf as sharing their residual would change the result.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use seen. Gaussian integration of a weak-field shell gives neither the Poisson weights nor the full hierarchical covariance law. The same Gaussian identity applies in the abelian model.
