---
name: Noisy sums with fixed marginals and a refinement inequality
does: Builds a correlated coupling with controlled sum information and trades noisy block cost against a decrease in exact cost.
use_when: One has a return estimate uniform in the sampling distribution but must keep specified marginals.
kind: comparison
field: Harmonic analysis and entropy
status: proved
checked: Codex derived the symmetric dual and checked the two-output conditioning direction and shared mark by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-Fourier-convergence-in-L-log-L-September-23-2026/paper.pdf §3.1–3.2, variational construction, §4.1, gluing
found: 2026-12-26
---

## Statement

**PROVED** finite steps. Write $mS$ for the $m$-fold sumset of a nonempty finite $S\subset\mathbb Z$. Let $T\ge1$ integral, $c:TS-TS\to[0,\infty)$ finite with $c(0)=0$, $U$ uniform on $S$. If for **every** probability $\lambda$ on $S$ two independent sums $Y,Y'$ of $T$ iid letters of law $\lambda$ satisfy $\mathbb E e^{-c(Y'-Y)}\ge e^{-E}$, there is an exchangeable tuple $X^T$ of marginals $U$ and a joint output $Z\in TS$ with
\[
 D(X^T\Vert U^T)+I(X^T;Z)+\mathbb E c(Z-\sum X_i)\le E.
\]

For any finite pair $(X,W)$, $X\in S$, let $(Y_m,V_m)$ be the sum and context list of $m$ independent copies. Set $G_m=H(Y_m\mid V_m)$. For $r\ge1$ let $K_m(W;r)$ minimize
\[
 rG_m-H(Y_m^r\mid \sum_aY_{m,a}+\Gamma,V_m^r)+\mathbb E c(\Gamma)
\]
over all couplings of $r$ such rows and $\Gamma\in TS-TS$ with the prescribed individual row laws. Let $I_r$ be the analogous minimum for $m=1,\Gamma=0$. With $m\ge2$, refine the context of the first letter to $W'=(V_m,Y_m)$. Then
\[
 G_1(W)-G_1(W')=G_m-G_{m-1},\quad
 I_r(W)-I_r(W')\ge K_m(W;r)-K_{m-1}(W;r).
\]
An independent coin of probability $\zeta$ revealing this extra data, with coin retained, multiplies the equality and the lower bound by $\zeta$.

## Why it works

Minimize $T H(U)-H(X^T\mid Z)+\mathbb E c$. The uniform marginals are relative interior, so supporting hyperplanes give finite multipliers. Permutation averaging reduces the concave dual to a common multiplier $\log\lambda$, with value
\[
 -T D(U\Vert\lambda)-\log\max_{z\in TS}\mathbb E_\lambda e^{-c(z-Y)}.
\]
Average the maximum against $Y'$ to bound it. Symmetrize the primal too.

**CHECKED.** Glue independent optimizers for $I_r$ and $K_{m-1}$ with letter and block vectors $B,C$ and outputs $Z_B,Z_C$. Use $B+C$ with $Z_B+Z_C$ for the new noisy trial and $B$ with $B+C$ in its contexts for the exact trial. Row entropies cancel by invertibility. Conditioning both new joint entropies additionally on both old outputs can only lower their sum, which then equals the old sum by the chain rule. Keep the same error. Synchronize the partial-reveal coin across rows.

## Limits

The first assertion uses only the indicated moment condition from the longer compression lemma. Testing just uniform $\lambda$ loses dual control. The second needs independent letters within each new row, and no independence across rows. I did not verify the full Fourier maximal theorem.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Test a finite model of seam charges. An ordered product of noncommuting holonomies breaks the common-multiplier reduction. Even the equality between the product of row outputs and the output of row products can fail. An abelian centre reduction alone cannot distinguish the weak-coupling control.

