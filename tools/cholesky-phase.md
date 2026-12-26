---
name: Cholesky phase comparison in the Macaev ideal
does: Approximate triangular factors by commuting unitaries with an error independent of matrix size.
use_when: A small positive defect is spread over many modes so triangular truncation may accumulate a large phase.
kind: comparison
field: Operator theory
status: proved
checked: Codex checked the path inequality, the diagonal commutator bound and a two-frequency case.
source: https://arxiv.org/pdf/2612.41112v1 §4, Lemmas 4.1–4.3, pp. 10–13 and Proposition 5.3
found: 2026-12-26
---

## Statement

PROVED. In a fixed ordered orthonormal basis let $P$ keep the strictly lower triangle and half the diagonal, use operator norm unless indicated, and put $\|B\|_\omega=\sum_{j\ge1}s_j(B)/j$ for decreasing singular values. For finite matrices $0\le B\le rI$, $r<1$, $\|B\|_\omega\le M_0$, let $L$ be lower triangular with positive diagonal and $LL^*=I-B$. If $K^*=-K$ and $KB=BK$, then with $a=(1-r)^{-1/2}$,
\[
\|L-e^{-K}\|\le e^{C a(a+1)M_0}\|P(B)-K\|,
\]
where $C$ bounds $P$ from Macaev norm to operator norm.

For $B=W\operatorname{diag}(b)W^*$ with $W_{rj}=N^{-1/2}e^{2\pi i rj/N}$ (zero-based indices), take
\[
K=W\operatorname{diag}(i\kappa_j)W^*,\quad
\kappa_j=(2N)^{-1}\sum_{p\ne j} b_p\cot(\pi(p-j)/N).
\]
Then $\|P(B)-K\|\le\|B\|$. In particular small operator norm can coexist with significant rotation.

## Why it works

CHECKED. Use $L_tL_t^*=I-tB$, $Y_t=e^{-tK}$. Differentiating and using the real diagonal gives $L_t'=-L_tP(C_t)$ for $C_t=L_t^{-1}B L_t^{-*}$. Since $Y_t^*BY_t=B$, the ideal inequality gives $\|C_t-B\|_\omega\le a(a+1)M_0\|L_t-Y_t\|$. Differentiate $L_tY_t^*$ before taking norms so that no $\|K\|$ enters Gronwall. CITED. Classical triangular truncation bound, also derived in Lemma 2.2.

PROVED. In Fourier coordinates the residual is $b/2+[b,H]$ with $b$ diagonal and $H=W^*\operatorname{diag}((N-1-2j)/(2N))W$. CHECKED. Subtract $\|b\|I/2$ inside the bracket and use $\|H\|\le1/2$. For $N=2$ both cotangents vanish and direct conjugation gives off-diagonal entries $\pm(b_0-b_1)/4$ as required. With many frequencies near one end, the cotangent can instead accumulate a harmonic sum.

## Limits

Dimension independence requires both bounds. A fixed positive diagonal defect repeated N times already costs order log N. The approximation is in norm and gives no general two-sided eigenvalue matching for a nonnormal factor. I did not verify the full infinite direct sum realization.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open as a diagnostic. Order finite interface modes by scale and measure the weighted singular sum of a candidate positive residual before triangular factorization. Reject if a nonvanishing residual has growing multiplicity or the inverse margin vanishes. The physical transfer operator is self-adjoint, so an auxiliary triangular phase by itself cannot imply a gap.
