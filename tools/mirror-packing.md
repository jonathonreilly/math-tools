---
name: Mirrored bids with a weighted repair budget
does: Round sparse distributions of valuable sets while bounding the total inverse sparsity of the losers.
use_when: Sets compete for indivisible items and a second pass can repair a small weighted subset.
kind: construction
field: Fair division
status: proved
checked: I checked tightness, the tie rule and the weighted expectation.
source: https://arxiv.org/pdf/2612.35816v1 pp. 11–14, Lemma 4, Claim 3 and Appendix on fixed points
found: 2026-12-26
---

## Statement

**PROVED.** On a finite item set \(M\), let \(n\ge2\) agents have normalized monotone nonnegative subadditive valuations \(v_i\) on subsets. For each \(i\) assume a law on sets \(T_i\) of value at least \(\tau_i\ge0\) with every inclusion probability at most \(\kappa_i\in(0,1/n]\). There are disjoint \(A_i\) with
\[
 \sum_{i:v_i(A_i)<\tau_i/2}\kappa_i^{-1}\le n^2 .
\]

## Why it works

**PROVED.** Put \(d_i=\lfloor1/(n\kappa_i)\rfloor\). Transform independent opponent bid laws by drawing \(d_i\) independent opponent profiles. On \(T_i\), sampled independently, bid one above the largest opposing integer bid seen on that item. Else bid zero. Seek simultaneous fixed laws.

**CHECKED.** On laws of nonnegative integer vectors with coordinate means at most \(B/n\), \(B=n^2\max_i\kappa_i\), the output mean is at most \(\kappa_i[1+d_i(n-1)B/n]\le B/n\). Markov and a union bound give uniform tightness. Fatou gives closedness in total variation. On this countable space tightness gives precompactness by finite truncation. Products of finitely many laws and pushforward are continuous there. Apply the **CITED** Schauder theorem on the compact convex product.

**CHECKED.** Draw actual independent fixed bids, awarding only strict wins. Conditional on \(T_i\), call the actual opponents profile zero. Among it and the simulated profiles, let \(X_p\) collect items of \(T_i\) on which profile \(p\) has the unique highest opposing maximum. The \(X_p\) are disjoint even with ties. Agent \(i\) gets \(T_i\setminus X_0\). Any two complements cover \(T_i\), so at most one has value below half. Exchangeability gives failure probability at most \(1/(d_i+1)\le n\kappa_i\). Sum weighted expectations.

## Limits

**ARGUED.** The weight budget allows many failures. It needs a repair procedure such as [price repair](price-repair.md). This fixed point gives no running time. Marginal bounds alone do not make the different items independent.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Disjoint support packing would require a subadditive value for the gain after cancellations. Test two terms of opposite sign before treating it as monotone.
- **ARGUED · Maximin share approximation (2026-12-26).** Worked in the paper. For stronger constants test whether the losing subsets can be repaired without a second use of each item.
