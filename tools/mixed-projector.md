---
name: Testing a leading state with two mixed traces
does: Use two mixed moments of a trial density to certify near purity of another density without diagonalization.
use_when: Two transfer operators can be glued and the reference has a much cheaper power calculation.
kind: decay-and-gaps
field: Spectral theory, local adaptation from quantum information
status: conditional
checked: I derived the positive polynomial and threshold. Lean checked the finite weighted sum and scalar pressure implications in work/Pressure.lean.
source: https://arxiv.org/pdf/2612.35859v1 Supplemental Lemmas 1 and 7 for the reference strategy only. The polynomial and thresholds are local work.
found: 2026-12-26
---

## Statement

**CHECKED · local extension.** Let \(A,B\) be positive trace-class operators of trace one on the same separable Hilbert space. No commutation, domination or known eigenbasis is required. Choose real \(c\ge9/10\). Put
\[
 X=\mathrm{Tr}(AB^4),\qquad Y=\mathrm{Tr}(AB^5),\qquad
 M_c=1-5X/c^4+4Y/c^5 .
\]
If \(M_c\le1/3025\), then \(B\) has a simple largest eigenvalue \(>7/8\). Its eigenprojection \(P\) satisfies
\[
 1-\|A\|_{\rm op}\le\mathrm{Tr}((I-P)A)\le1/3003,\qquad
 -\log\mathrm{Tr}(A^2)\le2/3001 .
\]
For \(X>0\) the optimal allowed choice is \(c=\max(9/10,Y/X)\). At the interior optimum \(M_c=1-X^5/Y^4\). If \(X=0\) the test fails.

## Why it works

**CHECKED.** Use
\[
 h(t)=1-5t^4+4t^5=(1-t)^2(1+2t+3t^2+4t^3).
\]
For the eigenvalues \(\lambda_i\) of \(B\), including zeros, use the nonnegative weights \(a_i=\langle i|A|i\rangle\), summing to one. The cost is the mean of \(h(\lambda_i/c)\). If all \(\lambda_i\le7/8\), then every argument is at most \(35/36\), so the cost is at least \(1/1296\). Otherwise the remaining arguments are below \(5/36<1/7\), where \(h(t)\ge1-5/2401>3003/3025\). This bounds the entire tail, including any missing support. Now \(\mathrm{Tr}(A^2)\ge\|A\|_{\rm op}^2\ge1-2/3003\), and \(-\log t\le(1-t)/t\) on the unit interval away from zero. Differentiate the cost to get \(20(cX-Y)/c^6\).

**CHECKED · second form.** Let \(A=V^*V\), \(D=B/c\). Then \(M_c=\sum_{j=0}^3(j+1)\|V(I-D)D^{j/2}\|_{\rm HS}^2\). This is a nonnegative form to use when cancellation of the two mixed moments is numerically unstable. The double zero suppresses error in the fitted leading value. The missing first three powers keep all small eigenvalues close to unit cost.

## Limits

**CHECKED.** Without the lower cutoff on \(c\), \(A=B=I_n/n,\ c=1/n\) would give zero for arbitrarily low purity. Conversely, for any reference eigenvalue \(s\ge9/10\), choosing \(c=s\) makes \(M_c\le\mathrm{Tr}((I-P)A)\), since \(0\le h(t)\le1\) for \(0\le t\le1\). This shows exactly why a poor trial direction is expensive. Choosing a projector from the unknown solution would import the problem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Use an independently specified coarse transfer density \(B\) lifted by an isometry. Compute only \(\mathrm{Tr}(AB^4)\) and \(\mathrm{Tr}(AB^5)\) at fixed geometry, then optimize the one scalar. Reject the trial if \(5X/c^4-4Y/c^5<3024/3025\) even at the optimum. See [coverage](../coverage/2026-12-23.md) for the four rectangles, rejection by an omitted sector and the product-state obstruction.
