---
name: Hidden levels and likelihood swaps in batched sampling
does: Bound allocation to a hidden pair by swapping roles against a large pool with comparable likelihoods.
use_when: Fixed batches let a learner concentrate later queries on rare roles inferred from earlier feedback.
kind: bound
field: Sequential decision theory
status: proved
checked: CHECKED by Codex on the swap count, scale identity and corrected stopping budget
source: https://hexagonmath.org/2612.08019v1 §§3–9, swap lemma, first hit and final batch
found: 2026-12-26
---

## Statement

PROVED swap estimate. Assign roles to finitely many arms by a permutation-invariant prior with fixed counts. Conditional on the roles, arm reward sequences are independent with laws determined by role. A batch allocation \(q_i(h)\ge0,\ \sum_i q_i=b\) uses only previous history \(h\) and independent randomness (condition on the seed). Let \(A,J\) be disjoint role classes with \(a\) arms in \(A\). Let goodness depend only on the transcript and index. For every good arm assume its observed likelihood ratios between any role in \(A\) and any in \(J\) are in \([e^{-c},e^c]\), with common support. Let \(X\) count good arms in \(J\). Then for any \(r>0\),
\[
 E\left[1_{X\ge r}\sum_{i\in A,\ i\ {\rm good}}q_i(h)\right]
 \le e^{2c}ab/r.
\]
Here \(i\in A\) refers to the hidden assignment. For two target arms and \(r=n/4\), the probability of more than \(Mb/n\) pulls on them while both are good and \(X\ge r\) is at most \(8e^{2c}/M\).

## Why it works

At a fixed transcript each good target index has at least \(r\) possible good swap partners on the event. Only two likelihood factors change, even under adaptive past allocations. At the image assignment the old partner is one of at most \(a\) target indices. Sum first over assignments, then weight by the history-measurable allocation. For successive pools charge the first failure of the pool size, since conditioning the whole prior on future good events can spoil symmetry.

Source construction. Fix \(L\ge2,\ 0<\theta\le1/2\) rational, \(\delta_l=l-1+2^{-l}-\theta(1-2^{-l}),\ \sigma=\delta_L\). Choose \(\alpha\) a large integer power clearing the exponent denominators. Nest uniform pools of size \(\alpha^{\sigma-\delta_l}\) for \(0\le l<L\), ending in a random signed pair. Level zero pays zero. Other discarded levels pay Bernoulli means \(1/2-c_1\alpha^{-\delta_l}\), the pair \(1/2\pm c_2\alpha^{-\sigma}\). Prepend powers \(\alpha^i,\ 1\le i\le\lfloor\sigma-\theta\rfloor\), then batches \(b_j=\alpha^{\sigma-\theta+j-1}\) through \(j=L+2\). The constants are chosen in §§6–9. CHECKED. \(b_j/n_{j-2}=\alpha^{2\delta_{j-1}}\) through the penultimate batch. This matches inverse squared separation at each new level. The last batch yields exponent \(2-(1+\theta)2^{-L}\) relative to the sum of inverse gaps.

## Limits

CHECKED correction to §9. The stop permits \(T_0+P_0\) pair pulls. The first KL bound printed with \(T_0\) alone needs the full budget. For pair gap parameter \(\delta\to0\), per-pull KL is \(2\delta\log((1+2\delta)/(1-2\delta))\le9\delta^2\) eventually. With \(\delta^2T_0\le1/16,\ \delta^2P_0=o(1)\) the bound is still below one. Also \(1/(4e)-0.05>0.04\) directly, without rounding up. I did not audit the growing-depth constants.

## Tried on

- Batched bandit lower bounds (2026-12-26) — Use a fresh comparable pool at each resolution. Reject a construction if previous rewards already identify the best pair.
- Yang–Mills — A center flip is not an exchangeable assignment of hidden levels. No use identified.
