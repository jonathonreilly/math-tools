---
name: Cut expansion from random even batches
does: Guarantee expected crossings of any fixed cut for arbitrary pairings inside uniformly allocated batches.
use_when: The within-batch matching depends on ranks or other features and individual edge probabilities are hard to control.
kind: counting
field: Probability and random matching
status: proved
checked: CHECKED the first-hit argument and factor eight by hand.
source: https://arxiv.org/pdf/2612.36369v1#page=7 PDF pp. 7–8, §2, lemma on games crossing a cut
found: 2026-12-28
---

## Statement

**PROVED.** Allocate $N$ distinct labels, $N\ge4$ even, uniformly to $2\le q\le N/2$ prescribed even batches of nearly equal sizes (round $N/q$ to the two adjacent even integers). Pair all labels inside their batches, however adaptively. For a cut fixed before allocation with smaller side of size $s$, the expected number of crossing pairs is at least $\min(s,q)/8$. For a prefix of a fixed total order with consecutive pairing in each batch the count is at most $\min(s,q)$ deterministically.

## Why it works

**CHECKED.** Pair as many slots of a batch as possible with outside slots before assigning labels. At least $N/q$ slots participate because both sides have at least $N/(2q)$ slots. Expose the $s$ labels in order. Until one hits a paired slot the chance is at least $1/q$ per draw, giving hit probability at least $1-(1-1/q)^s\ge s/(q+s)$. At the first hit its mate is outside the smaller label set with probability at least $1/2$. Now forget orientation and condition on unordered pair contents. On existence of a mixed slot pair its fair orientation randomizes batch parity. An odd count forces a crossing. Summing gives $qs/(4(q+s))$. Consecutive pairing crosses a prefix exactly once per odd batch.

## Limits

The cut may depend on external ranks independent of allocation. Selecting the cut after observing the batches breaks the estimate. No check of all stationary drift or uniqueness estimates.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. For Wilson links the available pairings must respect locality, whereas uniform allocation can connect arbitrarily remote sites.
