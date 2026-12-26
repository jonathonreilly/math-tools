---
name: Aligning quantization cells to repeated values
does: Choose a slightly tighter error allowance that puts a high-mass value exactly on the reconstruction lattice.
use_when: A few repeated or tightly clustered values dominate distortion under uniform prequantization.
kind: construction
field: Scientific computing
status: tested-only
checked: CHECKED the ideal squared-error model and a failure of the candidate set to guarantee optimality. No compressor or data benchmark replayed.
source: https://arxiv.org/pdf/2612.40040 §3.2 (1), §4.2 Algorithm 1, pp. 4 and 6–7
found: 2026-12-26
---

## Statement

CHECKED model. For $e>0$ use nearest reconstruction $Q_e(x)=2e\,\mathrm{round}(x/(2e))$. Suppose exact atoms $c_j\ne0$ have masses $p_j$, zero has mass $p_0$, and the rest has error uniform on $[-e,e]$ at the candidate step. Then
$$D(e)=\sum_jp_j(c_j-Q_e(c_j))^2+(1-p_0-\sum_jp_j)e^2/3.$$
The paper tests this search rule. For requested $e_0>0$, $0<W<1$ and arithmetic spacing $u$ at the sample's largest magnitude, keep $e_0$ and the candidates $|c_j|/(2n)$ for positive integers $n$ in the sense that the resulting bounds lie in $[(1-W)e_0,e_0-2u]$. Reject alternatives that change a cluster's integer code bit length. Choose the largest survivor within 0.1 dB of the minimum modeled distortion, i.e. $D\le10^{0.01}D_{\min}$. Revert unless the predicted gain $10\log_{10}(D(e_0)/D(e))$ reaches a prescribed threshold. For zero baseline distortion keep the original, and for a positive baseline and zero candidate treat the gain as infinite.

## Why it works

CHECKED. Every copy of an atom has identical rounding error. At its candidate this vanishes in exact arithmetic. The background contribution is the integral of $x^2/(2e)$ on $[-e,e]$. A cluster of variance $v_j$ contributes $p_j[(c_j-Q_e(c_j))^2+v_j]$ if it stays in one cell. Thus an error allowance itself changes the alignment. The paper estimates the masses by sampling.

## Limits

Only the codec can guarantee its arithmetic error bound. Bit lengths do not determine compressed size. CHECKED counterexample to global optimization of the model. A half-mass at 2 and a half uniform-error background give $2(1-e)^2+e^2/6$ near $e=1$, minimized at $12/13$. On $[0.9,1]$ the atom proposes only 1. There is no theorem of optimality.

## Tried on

- Yang–Mills (2026-12-26). No proof use seen. A sampled distortion or smaller storage footprint cannot certify an extensive free-energy cancellation.
