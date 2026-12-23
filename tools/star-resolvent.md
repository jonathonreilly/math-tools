---
name: Resolvent tests for star constraints
does: Turns overlapping positive moment constraints into symmetric edge budgets with a two-column correction.
use_when: Local pair scores share a matrix and competing edges cannot be charged independently.
kind: bound
field: Quantum optimization
status: proved
checked: Codex rederived the column budget and projected inequality
source: https://hexagonmath.org/2612.05844v1 §§2, 4.2–4.3, Lemmas 2–3 and Appendix A
found: 2026-12-22
---

## Statement

PROVED · Let \(q=q^t\) be real with zero diagonal and \(0<q_{ij}<2\) off diagonal. Set \(B_{ij}=1-2q_{ij}, b_i=Be_i\). Suppose
\(S_i=B+4\operatorname{diag}(q_{i\bullet})-b_ib_i^t\succeq0\) for every \(i\).
Use \(k=9.5,\ R=B+kI,\ T=BR^{-1},\ C=4(k+1)/k\).
Then \(m_{ij}=C(k-4q_{ij})T_{ij}^2\) off diagonal, zero on it, satisfies
\[
 \sum_j m_{ij}+C(Te_i)^t S_iTe_i=1-(1-2(k+1)T_{ii})^2\le1.
\]
For \(i\ne j\), set \(u=T(e_i+\lambda e_j)\) for real \(\lambda\), \(d_\ell=k-4q_{i\ell}\). Before averaging with the swapped pair the estimate is
\[
\sum_{\ell\ne i,j} d_\ell u_\ell^2
 \le u^tRu-(b_i^tu)^2-d_i u_i^2-d_j u_j^2
 -\frac{(e_j^tS_i u)^2}{4q_{ij}(2-q_{ij})}.
\]
Only the two-by-two blocks of \(B,T\) enter the right side since \(RT=B,\ BT=B-kT\).

## Why it works

CHECKED · \(R=S_i+b_ib_i^t+\operatorname{diag}(d)\succ0\). For \(z=Te_i\), \(Rz=b_i\), so \(z^tRz=b_i^tz=1-kT_{ii}\). Removing \(kT_{ii}^2\) from \(s-s^2\) at \(s=1-kT_{ii}\) gives the first identity after scaling. Minimize \((u-ce_j)^tS_i(u-ce_j)\) over \(c\) to get the second. The cross term on the left detects shared neighbors.

## Limits

Dropping negative coordinates before squaring a sum may increase it. The second formula needs a nonzero pivot. I did not replay the final circuit comparison or interval certificate.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Try star matrices of gauge-invariant loop moments across a cut. Kill the transfer if no common \(B\) with this diagonal correction exists, or if the per-vertex allowance still sums to the cut area.
