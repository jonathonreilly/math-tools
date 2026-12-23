---
name: Fourier separation of a shared tensor leg
does: Separate matched sectors into full direct summands while retaining an auxiliary dot product.
use_when: Two tensor legs determine a common block and the third is shared across blocks.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked the phase, degeneration and type-class entropy bound by hand. No audit of the resulting exponent.
source: https://github.com/openai/math/blob/main/preprints/Matrix-Multiplication-Nine-Fourths-October-2-2026/build/paper.tex finite separation proposition and shared-leg corollary via https://arxiv.org/html/2610.17090v1 §8.3.2
found: 2026-12-22
---

## Statement

**PROVED.** Over $\mathbb C$ write $A=\sum_{h=1}^M A_h$ with $A_h\in X\otimes Y_h\otimes Z_h$, where both $\sum Y_h$ and $\sum Z_h$ are direct and no mismatched terms occur. Then
\[
 A^{\oplus 5M}\ \rightsquigarrow\
 \bigoplus_h (A_h\otimes B_X(M)),\qquad B_X(M)=x\sum_{u=1}^M y_u z_u .
\]
The arrow denotes degeneration by legwise Laurent-polynomial substitutions with a finite tensor limit. All three output spaces split by $h$.

For nonzero blocks and a nonnegative tensor invariant $\lambda$ additive on direct sums, multiplicative on tensor products, normalized to one on rank one and monotone under linear restrictions and degenerations, put $p=\log_2\lambda(B_X(2))$. For every probability vector $q$,
\[
 \lambda(A)\ \ge\ \exp(pH(q))\prod_h\lambda(A_h)^{q_h},
 \qquad H(q)=-\sum q_h\log q_h .
\]

## Why it works

**CHECKED.** Set $L=5M$, choose a primitive $L$th root $\zeta$ and map copy $0\le r<L$ by
\[
 x_a\mapsto\sum_g\zeta^{2rg}X_{ag},\quad
 y_{hb}\mapsto\sum_u\zeta^{r(u-h)}Y_{hbu},\quad
 z_{hc}\mapsto L^{-1}\sum_v\zeta^{-r(v+h)}Z_{hcv}.
\]
All new indices run from 1 to $M$. Summing keeps $u-v+2(g-h)=0$ exactly since the absolute value is at most $3(M-1)$. Multiply the new variables by powers of a parameter with exponents $g^2,hu-h^2,-hv$ respectively. The surviving total weight is $(g-h)^2$, so degree zero forces $g=h$ and $u=v$. The latter equality gives a dot product.

The monotone multiplicative function $\lambda(B_X(m))$ is $m^p$ by trapping $m^N$ between consecutive powers of two and taking roots. In $A^{\otimes N}$ restrict both marked legs to words of rational type $q$, choosing $Nq_h$ integral. There are $K=N!/\prod(Nq_h)!$ sectors. Separation gives $5K\lambda(A)^N\ge K^{1+p}\prod_h\lambda(A_h)^{Nq_h}$. Take roots, use Stirling, then continuity in $q$.

## Limits

The auxiliary index supplies no extra independent first leg. A single unmatched sector may destroy the square identity. Negative exponents before collecting terms preclude a direct bounded-norm comparison. The entropy gain is zero at $p=0$.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** Check whether a cut spin network has a shared multiplicity leg with exact sector matching on the other legs. Even if so, positive partition weights need a monotone compatible quantity. Degeneration with divergent leg norms kills a naive transfer to energy.
- Matrix multiplication exponent (2026-12-22) — **ARGUED, open.** Look for families with many matched sectors and a lower bound on the relevant $p$. An extremal character with vanishing $p$ removes this gain.
