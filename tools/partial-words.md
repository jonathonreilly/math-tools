---
name: Weighted partial words for Shannon capacity
does: Converts one separated partial family with weight above one into a strict capacity lower bound.
use_when: Different branches fix different numbers of letters and can recycle all unfilled coordinates.
kind: construction
field: Zero-error information theory
status: proved
checked: CHECKED by Codex, recurrence, base lengths and strictness by hand
source: https://arxiv.org/pdf/2612.33533v1#page=2 (§II Lemma 1, §§VI–VII and Figure 3)
found: 2026-12-22
---

## Statement

PROVED for the seven-cycle. CHECKED extension to any nonempty finite simple confusability graph $G$. Fix a finite family of partial words on $n\ge1$ positions over $V(G)$. Each two distinct members must both specify some coordinate where the symbols are distinct and nonadjacent. Let $d_i$ be each member's number of specified coordinates. If $t>1$ and $\sum_i t^{-d_i}>1$, then $\Theta(G)=\sup_{m\ge1}\alpha(G^{\boxtimes m})^{1/m}>t$, where $\alpha$ is independence number and the product confuses words agreeing or adjacent in every coordinate.

## Why it works

CHECKED. An empty support would preclude any other member. Choose $q>t$ close enough to preserve the strict sum. For $m\ge n$ place each template in the first $n$ positions and fill all remaining positions in order with an optimal independent code of length $m-d_i$. The branches are mutually distinguishable. With $A_0=1$, $A_m=\alpha(G^{\boxtimes m})$ this gives $A_m\ge\sum_i A_{m-d_i}$. Start at $m<n$ with $A_m\ge q^{m-n}$ and induct. Taking roots yields capacity at least $q$.

## Limits

An expectation above one suffices only for a distribution of actual separated families. Different schedules may yield identical words. I did not replay the paper's integer checks. Proposition 4 assumes the needed estimate (3).

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Distinguishable branches could lower-bound a state count, whereas the excited trace needs an upper bound.
- Shannon capacity of the seven-cycle (2026-12-22) — open. The proposed strict bound at 3.25885212577686563 still needs separation and counting with multiplicities for the revised schedules. Look for duplicate completions first.
