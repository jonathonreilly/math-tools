---
name: Regret transfer by retaining a random play
does: Turn local regret into a contracting error recursion and preserve the small fraction of bad arms.
use_when: A fresh random challenger is often optimal but may be bad even after an excellent epoch.
kind: bound
field: Stochastic bandits
status: proved
checked: Reader derived the two recursions and checked the stopping bias bound. Full minimax constants not audited.
source: https://arxiv.org/pdf/2612.40129v1 §§4–5, Algorithms 1–3, Lemma 5.1 and Appendix B
found: 2026-12-26
---

## Statement

PROVED, dense case. K≥2 arms have means in [0,1], with independent centered 1-sub-Gaussian reward noises and bad fraction p≤1/2 (bad means strictly below the best). Play a uniform arm once. In epochs of lengths n=2,4,8,… compare the retained arm with a fresh independent uniform arm, retaining a uniformly chosen play from that epoch. Stop at any horizon T, truncating the last epoch. With the rule below expected cumulative mean regret is \(O(p\sqrt T)\).

If identical play that arm. Otherwise alternate to s plays each for s=1,2,4,…,n/2, committing for the rest of the epoch to the larger empirical mean when the absolute difference exceeds \(\sqrt{16\log(n/s)/s}\).

## Why it works

CHECKED. For unequal means separated by d, wrong commitment at s has probability ≤\((s/n)^4 e^{-sd^2/4}\) by pre-generating samples. Thus expected inferior share is ≤1/2+1/15<3/5. The wrong-commit regret is \(O(\sqrt n)\) by maximizing \(d e^{-sd^2/4}\) and summing geometrically. If nd² is bounded the same rate is trivial. Otherwise by the first dyadic s≥\(64d^{-2}\log(nd^2)\) the threshold is ≤d/2. Reaching each later stage costs a tail ≤\(e^{-sd^2/16}\) from the preceding check at s. This gives exploration regret \(O((1+\log(nd^2))/d)=O(\sqrt n)\) in this regime. Let b_i be the probability epoch i sees any bad arm. Both bad has probability ≤p b_i. Thus \(b_{i+1}\le p+(3/5+2p/5)b_i\), so b_i≤5p. If R_i is expected regret in the full epoch, the retained mean gap has expectation R_i/n. The next pair's minimum gap costs at most p times that. Hence \(R_{i+1}\le2pR_i+O(p\sqrt{2n})\). Divide by √(2n), sum geometrically, and dominate the last prefix by its full epoch.

## Limits

Regret alone cannot bound the probability of retaining an almost-tied inferior arm. Independence of the fresh challenger is essential. The sparse variant uses a larger candidate set.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no proof use seen. Selecting useful candidate inequalities is a search problem and would still require separate certification.
