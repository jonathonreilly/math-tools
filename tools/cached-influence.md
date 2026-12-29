---
name: One-sweep influence and its omitted interactions
does: Bound parallel update bias by fresh-path influences and identify which part a cached sweep estimates.
use_when: Recomputing conditionals after every coordinate is costly and simultaneous changes interact.
kind: comparison
field: Markov chains
status: proved
checked: CHECKED by Codex by a kernel telescoping argument and a three-coordinate cancellation example. Lean checks the four scaled values.
source: https://arxiv.org/abs/2612.39913 §3.3.1 Theorem 2 and Appendices B.3, C.1 Theorem 3
found: 2026-12-26
---

## Statement

PROVED. On a finite product space let \(\ell_i(\cdot|x)\) be fixed coordinate laws. Starting at \(x\), write \(X^{(j)}\) for the state after fresh updates \(1,\ldots,j\) and \(Y\) for independent parallel draws from the initial laws. With \(x^{j:v}\) replacing coordinate \(j\), put
\[
 A_{ij}(x)=E_{v\sim\ell_j(\cdot|x)}
 d_{\rm TV}(\ell_i(\cdot|x),\ell_i(\cdot|x^{j:v})).
\]
Then \(d_{\rm TV}(\mathcal L(Y),\mathcal L(X^{(n)}))\le\sum_{j<i}E A_{ij}(X^{(j-1)})\).

For all change probabilities \(0<p_m<1\) let \(C_m=1_{Y_m\ne x_m}\), \(p_m=E C_m\), \(\Delta_i=d_{\rm TV}(\ell_i(\cdot|x),\ell_i(\cdot|Y))\). Expand \(E[\Delta_i|C]=\sum_S b_S\prod_{m\in S}(C_m-p_m)\). Then
\[
 A_{ij}(x)=\sum_{S\ni j}(-1)^{|S|-1} b_S\prod_{m\in S}p_m,\qquad
 E[\Delta_i(C_j-p_j)/(1-p_j)]=b_{\{j\}}p_j.
\]

## Why it works

CHECKED. Telescope the kernels with fresh prefixes and frozen suffixes. Drop the suffix by total variation contraction, then telescope each changed conditional along its actual fresh prefix. For the second identity compare the conditional mean at the single flip \(e_j\) with its value at zero, multiplying by \(p_j\). Independence makes the score orthogonal to all terms except the singleton.

## Limits

CHECKED failure of the proxy. Start three bits at zero. The first two redraw fairly. The third has success probability \(1/4\) for equal first bits and \(3/4\) otherwise. Then \(A_{31}=1/4\) but the singleton score has mean zero since disagreement is equally likely conditional on either first bit. The bound uses fresh intermediate states. It does not certify the adaptive sampler.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested for block updates of a gauge sampler. The finite sum can grow with volume and a sampling-time discrepancy gives no physical transfer gap. Reject an argument that replaces the total influence by the score alone.
