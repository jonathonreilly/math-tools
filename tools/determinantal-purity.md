---
name: A sharp purity bound from determinantal occupancy
does: Certify a doubled trace from a quadratic trial on one positive trace-class operator and reject trial spaces with too little trace.
use_when: A single-period operator admits controlled linear tests and its full squared trace is unknown.
kind: decay-and-gaps
field: Spectral theory, adapted from probabilistic combinatorics
status: conditional
checked: CHECKED here by two hand derivations. Lean checked scalar implications including the four-rectangle budget.
source: https://arxiv.org/pdf/2612.39953 pp. 16–17, §5.1 (12), determinant-to-count step only. Local extension in this entry and work/Purity.lean.
found: 2026-12-26
---

## Statement

**CHECKED by hand, local extension.** On a separable Hilbert space let \(R\ge0\) be trace class with \(\operatorname{Tr} R=1\). Set
\[
 L=1-\operatorname{Tr}R^2,\qquad z=\operatorname{Tr}\big[R(I+R)^{-1}\big]-\tfrac12.
\]
Then
\[
        \frac{3L}{8+2L}\le z\le\frac L2,\qquad
        L\le\frac{8z}{3-2z}.                                       \tag{1}
\]
Equality in the lower bound holds precisely for rank at most two. For any Hilbert–Schmidt operator \(Y\) define
\[
 z_Y=\operatorname{Tr}[(I-Y)^*R(I-Y)]+\|Y\|_{HS}^2-\tfrac12 .
\]
One has \(z=\min_Y z_Y\). Thus **one linear test of \(R\)** with a specified trial and known Hilbert–Schmidt cost gives an upper bound for \(L\) by (1) whenever \(z_Y<3/2\).

**CHECKED, finite trial spaces.** With \(P\) an orthogonal projection, \(A=PRP|_{P\mathcal H}\), \(t=\operatorname{Tr}A\), restricting to \(Y=PYP\) gives
\[
  \min z_Y=\tfrac12-\operatorname{Tr}[A^2(I+A)^{-1}]
       \ \ge\ \frac{(1-t)(1+2t)}{2(1+t)}.                        \tag{2}
\]
This is a lower bound on the cost of using that space. It need not lower bound \(z\).

## Why it works

**PROVED in the source for its network determinant.** Independent Bernoulli choices represent the normalized determinant polynomial. **CHECKED extension.** Write \(\lambda_i\) for the eigenvalues of \(R\). Expand \(D(s)=\prod_i(1+s\lambda_i)=\sum e_k s^k\). Since \(e_k\le1/k!\), the expansion and differentiation at one are justified also in infinite rank. Then \(D(s)/D(1)\) generates a count of independent Bernoulli variables of means \(\lambda_i/(1+\lambda_i)\). Here \(e_0=e_1=1,\ e_2=L/2\). Write \(E=\sum_{k\ge2}e_k\). Subtracting half the total mass from the first moment cancels the terms of degrees zero and one together, leaving
\[
       2(2+E)z=\sum_{k\ge2}(2k-1)e_k\ge3E,\qquad E\ge L/2 .
\]
This gives the lower bound and its equality cases. No shifted-binomial minimization is needed since the trace fixes two coefficients.

**CHECKED independently by pairing eigenvalues.** Direct subtraction gives
\[
 2z=\sum_i\frac{\lambda_i(1-\lambda_i)}{1+\lambda_i}
 =\sum_{i<j}\lambda_i\lambda_j
 \left(\frac1{1+\lambda_i}+\frac1{1+\lambda_j}\right)\le L .
\]
For \(x=\lambda_i,y=\lambda_j,q=L/2\) the parenthesis is at least \(3/(2+q)\). After clearing denominators the difference has numerator \((1-q)(1-x-y)+3(q-xy)\ge0\). Sum to recover the lower bound.

**CHECKED.** Put \(Y_*=(I+R)^{-1}R\). Completing the square gives
\(z_Y-z=\|(I+R)^{1/2}(Y-Y_*)\|_{HS}^2\). The same completion on the compressed space retains the constant \(\operatorname{Tr}R-1/2=1/2\). Every eigenvalue \(a\) of \(A\) has \(a/(1+a)\le t/(1+t)\). Sum after multiplying by \(a\) to get (2).

## Limits

**CHECKED.** For \(R=I_N/N\), \(z=(N-1)/(2(N+1))\), so the upper constant \(1/2\) is sharp in the limit. If the only data are a compression and exact trace, testing \(\operatorname{Tr}A^2\) directly is often simpler. The trial form is of interest when a structured \(Y\) has accessible cost and one can integrate its single-period test. Choosing \(Y_*\) by definition imports the original spectral problem. A positive operator of trace one need not have small \(z\).

## Tried on

- **Yang–Mills (2026-12-26), CHECKED reduction, open estimate.** Double the four sides in order. Write \(Z_j\) for the rectangle with \(j\) doubled sides, all at one coupling and the same local normalization. For the next side assume \(Z_j=\operatorname{Tr}T_j^D,\ Z_{j+1}=\operatorname{Tr}T_j^{2D}\) with the full positive physical transfer, \(T_j^D\) trace class and \(Z_j>0\). Take \(R_j=T_j^D/Z_j\). The log defect \(w_j=2\log Z_j-\log Z_{j+1}=-\log(1-L_j)\) satisfies \(w_j(1-L_j)\le L_j\). If **each** trial gives \(z_{Y_j}\le1/4004\), (1) gives \(12010L_j\le8\) and \(12002w_j\le8\). Thus \(16\log Z_0-\log Z_4=8w_0+4w_1+2w_2+w_3\le120/12002<1/100\).
- **CHECKED rejection test.** Discard a proposed space for this sufficient test as soon as \(4004(1-t)(1+2t)>2(1+t)\). Even \(t=999/1000\) fails. A rank-one \(R\) with its range outside the space has zero true defect and still fails the trial test. Retaining only one gauge sector, or dropping a trace tail without a bound, can hide the entire problem. The determinant argument also holds for U(1). The missing selective input is a construction of cheap trials on the actual SU(2) trajectory.
- **CHECKED scope.** The Lean file checks the scalar inequalities over linearly ordered commutative rings after denominators are cleared, including the second pairwise argument and the numerical budget. The spectral identities, logarithm bound, transfer representation and existence of good trials are outside that file.
