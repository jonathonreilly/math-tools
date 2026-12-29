---
name: Recursive edit embedding by random partition histograms
does: Turns shorter-string ℓ₁ maps into a fixed multiscale embedding with additive block and child expansion costs.
use_when: A global alignment can shift many block boundaries but its local omissions have bounded total.
kind: multiscale
field: Metric embeddings
status: proved
checked: Codex checked the pairing with repeated target boundaries, the rate and the recurrence
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Circle-Obstructions-Binary-Codes-and-Histogram-Embeddings-for-Edit-Distance-September-27-2026/paper.pdf §8, Histogram estimates and Actual window lengths and two expansion estimates
found: 2026-12-26
---

## Statement

**PROVED.** Fix a finite nonempty alphabet, unit insertions, deletions and substitutions, integer cap $d\ge2$ and branching integer $B\ge2$. There are explicit finite-dimensional $\ell_1$ maps, noncontracting on each length $1\le n\le d$, with expansion $E_1=1$ and
\[
E_n\le 6(1+\lfloor\log_2d\rfloor)\left(2B+24\lambda\max_{t\le\lceil n/B\rceil} E_t\right),\qquad \lambda=4\log(2d).
\]
Padding to $d$ with a fresh letter adds factor at most two for variable lengths. Taking $B=\lceil\exp\sqrt{\log d\log\log d}\rceil$ for large $d$ gives distortion $\exp(O(\sqrt{\log d\log\log d}))$ independently of alphabet size.

## Why it works

Start with half the coordinate unit vectors. Split length $n$ into $\min(B,n)$ nearly equal fixed blocks. For each block of length $l$ and each dyadic $s\le l$ take its $s$ windows of length $l-s+1$, mapped recursively with distance $\rho$. Partition the entire finite window universe by independently selecting each threshold cut of weight $a$ in the $\ell_1$ decomposition with probability $1-e^{-\lambda a/s}$. Membership bits coincide with probability $e^{-\lambda\rho/s}$. Direct-sum the **count** histogram for each partition weighted by its probability, and multiply the sum across blocks and scales by six.

For a block at distance $k_j>0$ take the largest dyadic $s\le(k_j+2)/3$. Then $s\ge k_j/6$ and every cross-pair costs at least $k_j-2(s-1)\ge s$. A union bound gives expected histogram distance at least $s$. For expansion fix a longest subsequence with $k$ omissions each side. Cut the target after the same numbers of matches as each source boundary, permitting empty segments. Boundary drift is at most $k$, and the combined local omissions $e_j$ sum to $2k$. Pair starts at the same offset from those aligned boundaries whenever both starts belong to the original lists. At most $k$ windows per side remain unpaired per block. **CHECKED** at most $e_j$ source omissions and $2e_j$ matches near endpoints can be lost, even if a target window crosses the aligned segment. Thus paired distance is at most $6e_j$. Each pairing costs at most $2\lambda\rho/s$, giving the recurrence.

## Limits

All partitions are fixed before a comparison. Complexity can be enormous. Normalized probability histograms require weight $s$ (total variation needs $2s$). The depth is at most $\lceil\log_B d\rceil$ by iterating ceilings. Fresh padding preserves the original distance from below by erasure, and its subsequence deficit is $\max(|x|,|y|)-\operatorname{LCS}(x,y)$, giving the factor two.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for a direct bound. Recursion adds a factor growing with depth and labels discard ordered holonomy products. Test cyclic words with identical local counts and different ordered products before trying a histogram observable.
