---
name: Testing a dependent pair against conditional product laws over many refinements
does: Force a small fraction of successful dependence tests when independent hits are rare and one label is reused.
use_when: Two measurements share a hidden index and a geometric estimate holds only after making them independent.
kind: multiscale
field: Kakeya theory and information theory
status: proved
checked: Codex derived the finite-window inequality and checked the need to hold the experiment fixed.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/paper.pdf) §8, pair information on a refinement gap and transfer from independent projections [TeX lines 441–789](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kakeya-maximal-conjecture-in-three-dimensions-September-23-2026/build/sections/60-projections.tex#L441-L789)
found: 2026-12-22
---

## Statement

PROVED (source mechanism). Use finite random variables, nested observations $J_r$ (each earlier one is determined by each later one and base $E$), and a fixed pair of labels $(L_0,L_1)$. For $m$ windows $[s_i,t_i]$ ordered with $s_i<t_i\le s_{i+1}$, put $B_i=(E,J_{s_i},L_0)$. Given $B_i$ use the actual conditional joint law of $(J_{t_i},L_1)$ and the product of its two conditional marginals. Suppose a test depending only on this pair and $B_i$ succeeds with probability one in the actual law. If the product hit probability is at most $e^{-\lambda_i}$ on a set of bases of probability $p_i$, $\lambda_i>0$, then
$$
 \sum_i p_i\lambda_i\le H(L_0,L_1\mid E).
$$
CHECKED finite extension. If the actual hits on those bases have conditional probabilities $a_i(B_i)$ instead, replace each term by the integral there of $\max(0,a_i\lambda_i-h_2(a_i))$, with binary entropy in nats.

## Why it works

CHECKED. Relative entropy decreased to the hit indicator bounds the conditional mutual information from below by the stated charge. The chain rule bounds each such information above by
$$
 I(J_{t_i};L_0,L_1\mid E)-I(J_{s_i};L_0,L_1\mid E).
$$
These differences of a bounded increasing function telescope. For a moving window of width $q$ the analogous integral is at most $q H(L_0,L_1\mid E)$. A summable sequence of normalized integral bounds yields almost-everywhere small increments by Tonelli.

PROVED application. Keep both events on the same line index. Under the true law, changing frames hits the recorded target support. Under the product, first freeze nuisance bins in the original law, apply independent projection estimates, then pay marginal bias on the whole mixture. If $\nu\le K\mu$, deleting bases with $\nu(B)<\mu(B)/K$ costs at most $1/K$ in $\nu$, and elsewhere the conditional bias is at most $K^2$.

## Limits

CHECKED. Fresh labels equal to the next independent fair bit succeed every time at independent cost $\log 2$ per step. A single one-bit budget would be false. Counting support under unconditional products, changing the tilt at each cut, or invoking typicality under a different law invalidates the comparison. I did not verify the stationary Kakeya geometry or planar projection theorem.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open. Use one coarse color-axis label shared by many block observations under the **same** law. Bound the product hit with independent axes, then test whether the conditional spread persists after all earlier blocks are revealed. The [worked diagnostic](../coverage/openai.md) shows where this fails and what would have to be measured. This is an obstruction to persistent alignment, not a trace bound.
- Pinned distance estimates — ARGUED, untested. Keep the same pin label as the point observation is refined. Check product hits conditional on the earlier cells.
