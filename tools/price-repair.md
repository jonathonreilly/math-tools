---
name: Price-normalized repair of a partial packing
does: Turn a bound on total price mass into disjoint remnants of individually valuable bundles.
use_when: Each user has a full partition and every cheap deletion costs little in value.
kind: construction
field: Fair division
status: proved
checked: I checked strict improvement including the case of a saturated budget.
source: https://arxiv.org/pdf/2612.35816v1 pp. 14–16, Lemma 5 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** (Lemma 5 in price form). Each \(i\in U\) has a partition of finite \(M\) into \(n\ge1\) bundles, each worth at least \(m_i>0\) for a nonnegative subadditive valuation \(v_i\). Nonnegative additive prices \(p_i\) satisfy \(p_i(S)<1\Rightarrow v_i(S)<2m_i/3\) for all subsets. Suppose \(\sum_{i\in U}p_i(M)\le n^2\). Then some disjoint \(S_i\), each contained in one of its owner's bundles, have \(v_i(S_i)\ge m_i/3\).

## Why it works

**CHECKED.** Put \(w_i=p_i(M)/n^2\). All bundle prices are at least one. Choose a bundle \(P_i\) and a retained part \(S_i\subseteq P_i\) per user, disjoint only in the retained parts. Maximize
\[
 \sum_i w_i(1+p_i(S_i))/p_i(P_i).
\]
If \(p_i(P_i\setminus S_i)\ge1\), its term is at most \(w_i\). Give \(i\) a uniformly random whole bundle \(P\) from its partition, deleting \(P\) from the other retained sets. Its expected gain is at least \(w_i\,\mathbb E[1/p_i(P)]\ge w_i n/p_i(M)=1/n\). Each item is removed with probability \(1/n\), so the other terms lose at most \((1-w_i)/n\) in expectation. Strict improvement is impossible. Now use subadditivity to subtract the cheap missing part.

## Limits

**ARGUED.** In the source the prices come from an LP and the budget from [mirrored bids](mirror-packing.md). Here both are hypotheses. The maximizing state need not be easy to find. This gives a fresh allocation on all items, potentially interfering with the first allocation.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Removing a small set of low local action can change winding, so a cheap deletion guarantee for the global observable would need a separate proof.
- **ARGUED · Maximin share approximation (2026-12-26).** Worked for the residual agents of the paper. An improvement would need better deletion prices or lower congestion.
