---
name: Subtracting a rescaled probe before dividing out a local factor
does: Remove a scalar response while preserving a holomorphic marked product through zeros of the original factors.
use_when: A marked term has a useful character and an unwanted scalar term in its transform.
kind: comparison
field: Analytic number theory
status: proved
checked: CHECKED by Codex by expanding the local numerator, including a zero of the unmarked factor. Global contour estimates were not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf (§16 holomorphic correction and §12 finite probe https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/build/paper.tex#L6861-L6917) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/build/paper.tex#L8667-L8832
found: 2026-12-26
---

## Statement

**PROVED** Write the local data on a complex domain as holomorphic functions \(V,W,D,P^*,a,b\), with \(1-V,1-W,1-D\) nowhere zero. Set
\[
 P=P^*+(1-V)^{-1}+W/(1-W),\quad C=(1-V)(1-W)/(1-D),\quad H=CP .
\]
The replacement for the difference of a marked response and a rescaled ordinary response is
\[
 G=C(aP^*-bP)
 =\frac{(a-b)(1-V)(1-W)P^*-b(1-VW)}{1-D}.
\]
If \(aD=u,\ b=uW,\ E=P^*+D\), then
\[
 G+uH=C\{(u-b)(V/(1-V)-D)+(a+u-b)E\}.
\]
Thus the surviving main term is \(-uH\), with an explicit additive error. In finitely many disjoint finite sets of primes select one prime per set, replace its factor by \(G\), and sum over tuples with holomorphic weights. This stays holomorphic wherever the unselected products converge normally.

## Why it works

In the paper \(a=\overline{\eta(p)}Q^x,\ b=Q^{-w},\ Q=Np\), and \(u\) is the inverse sextic value at a unit. The two physical tests mark divisibility while changing \(Z\) to \(ZQ\), or change \(X,Y\) to \(X/Q,Y/Q\) with coefficient \(Q^{-3/2}\). A common \(Q^{z-1}\) factors out. Keep the prime windows fixed under all these changes.

**CHECKED** Insert \(P^*=E-D\). The scalar pieces sum to \(-u+(u-b)/(1-W)=0\). At \(P=0\) the expression is simply \(CaP^*\), even if the formal logarithmic response has a pole. This is why one must replace whole factors in the contour integrand.

## Limits

No small error follows without bounds on \(E,V,D\) and the remaining product. Nonunit rows require their separate formula, since the inverse character does not exist. Overlapping windows can select a prime twice and invalidate the single replacement.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), candidate for a finite test. Compare a marked plaquette insertion across the two volumes before normalizing. Require cancellation of the disconnected part while retaining an explicitly noncommuting term. Check first on a contractible patch with shared links, where a product rule can fail. The coverage note distinguishes the exact derivative identity from the missing estimate.
