---
name: Gram dual for a chain of positive operators
does: Reduce the best sum-constrained product norm to a tridiagonal positive-part trace.
use_when: A long ordered product shares one operator budget across all factors.
kind: bound
field: Operator theory
status: proved
checked: Codex checked the one-vector compression and the dual weights
source: https://hexagonmath.org/2612.08392v1 Lemma 2.1, Propositions 4.1–4.2, pp. 7, 10–11
found: 2026-12-26
---

## Statement

PROVED. For bounded positive semidefinite operators $A_i$ on a complex Hilbert space, $n\ge2$, $\|A_1\cdots A_n\|\le c_n\|\sum A_i\|^n$. The best universal $c_n$ is
\[
\max_{0\le G\le I}\sqrt{G_{11}G_{nn}}\prod_{i<n}|G_{i,i+1}|
=\min_W\frac{(\operatorname{tr} W_+/n)^n}{2\sqrt{ab}\prod_{i<n}2t_i}.
\]
Here $G$ has size $n$, and $W$ is real symmetric tridiagonal with diagonal $(a,0,\ldots,0,b)$ and adjacent entries $t_i$, all parameters strictly positive. $W_+$ discards negative eigenvalues.

## Why it works

CHECKED. Normalize the sum to be at most $I$. Follow any unit input through the factors from right to left. For current input $x$ replace $A$ by $vv^*$ with $v=Ax/\sqrt{\langle x,Ax\rangle}$, stopping if $Ax=0$. This preserves the output and decreases the budget by Cauchy–Schwarz. The column Gram matrix is a contraction, and conversely its square root supplies vectors. The rank-one product norm is exactly the displayed objective.

PROVED. Adjust successive phases to make adjacent entries nonnegative. Apply AM–GM to $2aG_{11},2bG_{nn},2t_iG_{i,i+1}$ with endpoint weights $1/2$ and internal weights one. Their weighted sum is $\operatorname{tr}(WG)\le\operatorname{tr} W_+$. At a maximum choose the parameters to make all these numbers one. The derivative of the log objective is then $W$, so the linear trace bound is attained.

## Limits

Requires a common positive budget. For two factors $a=b=t_1=1$ gives $1/4$, attained by $A_i=I/2$. No independent check of the large-$n$ constant.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open only for complementary factors. Try a product of different positive contractions preserving the vacuum, compressed to its orthogonal complement. Reject if $c_n\|\sum A_i\|^n\ge1$. Repeated copies of the same contraction already require control of the unknown norm.
