---
name: Entire block inversion from approximate returns
does: Combine two possibly singular resolvents into an entire invertible block matrix using two-sided power recovery.
use_when: Two evolutions intertwine and their powers factor back through the intertwiner up to superexponentially small errors.
kind: comparison
field: Operator theory and arithmetic cohomology
status: proved
checked: Codex checked coherence by hand. Lean checked both factored inverse compositions and the split error identity in work/Pivot.lean without axioms. Weighted realization and analytic estimates were not formalized.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L46836-L47120 (Synthetic III, §77, returns and entire comparison)
found: 2026-12-27
---

## Statement

**PROVED** for the paper's weighted recurrences. **CHECKED** bounded-operator version. Let \(Y,K\) be complex Banach spaces, \(A:Y\to Y,\ B:K\to K,\ f:Y\to K\) bounded with \(fA=Bf\). Suppose \(L_j:K\to Y\) have at most exponential norm growth and
\[
 \limsup_{j\to\infty}
 \big(\|A^j-L_j f\|+\|fL_j-B^j\|\big)^{1/j}=0.
\]
Write \(P=1-wA,\ Q=1-wB\), take \(R_k=A^{k-j}L_j,\ j=\lfloor k/3\rfloor\) for \(k\ge3\), and \(R_0=R_1=R_2=0\). Put \(H=\sum R_kw^k\) **formally**. After coefficientwise cancellation
\[
 M=\begin{pmatrix}P&-PH\\f&Q^{-1}-fH\end{pmatrix},\qquad
 N=\begin{pmatrix}P^{-1}-Hf&HQ\\-f&Q\end{pmatrix}
\]
are entire and \(MN=NM=1\). Neither separate inverse needs to exist at the evaluation point.

## Why it works

**CHECKED.** For integers \(k/4\le i,j\le2k/5\), put \(m=k-i-j\). The difference
\[
 A^{k-j}L_j-L_i B^{k-i}
 =(A^i-L_i f)A^mL_j+L_iB^m(fL_j-B^j)
\]
has norm with \(k\)-th root tending uniformly to zero. The other factors grow at most exponentially. Fixing \(i\) therefore permits changing \(j\), and conversely. Consecutive ranges overlap for large \(k\). Use a common \(j\) to bound \(R_k-AR_{k-1}\), a common \(i\) for \(R_k-R_{k-1}B\). The two diagonal errors \(A^k-R_k f,\ B^k-fR_k\) obey the same estimate by intertwining. These are exactly the four infinite tails. Formally factor \(M\) as the lower triangular matrix with rows \((P,0),(f,Q^{-1})\) times the shear with rows \((1,-H),(0,1)\). Reverse and invert using \(Q f=fP\). The convergent products agree everywhere.

**PROVED** in §77 one way to get the errors is exact recovery through output depth \(e^{ck}\) and residual decay \(O(e^{-d^\delta})\) in depth \(d\), after controlling growth and summing the tails. Returns compose by splitting the power roughly equally across two maps. **CITED** the summation and realization machinery uses Synthetic II §§55, 62, 66. The Banach calculation needs no arithmetic input.

## Limits

A geometric error usually gives only a finite disk. A fixed finite prefix with uncontrolled tail gives neither conclusion. At \(w=1\), \(f=1\) and \(A=B=1\) the block pair is invertible although both pivots vanish. A spectral gap needs a separate comparison with a known sector.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), failed for simple truncation.** Try \(A\) a normalized transfer operator, \(B\) a blocked one. For any unit eigenvector in \(\ker f\) of eigenvalue \(\lambda\ne0\), the first error is at least \(|\lambda|^k\). Drop even one such mode and entire recovery fails. For a bounded target disk first test whether every discarded eigenvalue is below the inverse radius, uniformly in cutoff.
- **ARGUED · Hasse–Weil continuation, open.** A candidate comparison of cohomological models must recover both powers with the required tail bounds. This algebra supplies no continuation of an individual determinant.
