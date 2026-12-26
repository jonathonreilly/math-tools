---
name: Antithetic vacancy coupling
does: Generate two exchangeable occupancy sets with prescribed draw marginals and a deterministic full union.
use_when: Independent simulations waste coverage by missing many of the same types.
kind: construction
field: Online algorithms
status: proved
checked: Reader checked the marginal transition and worst-case counter sum
source: https://arxiv.org/pdf/2612.40856 §6.2 Lemma 6.3, p. 14
found: 2026-12-26
---

## Statement

PROVED. Let $m\ge1$ labels be sampled uniformly with replacement $m$ times. Two copies $A,B$ of the set of labels seen can be coupled so $A\cup B$ is the universe and, conditional on the sizes, their missing sets are a uniform ordered disjoint pair. Thus every label belongs to both with probability $2p_m-1$, $p_m=1-(1-1/m)^m$.

## Why it works

Start $u=v=m$. On each of $m$ steps draw a fresh uniform integer $z$ from 1 through $m$. Using the old values, decrement $u$ if $z\le u$ and $v$ if $z>m-v$. In a fresh uniform permutation make the first $u$ labels absent from $A$ and the next $v$ absent from $B$.

CHECKED. Each counter has the unseen-count transition because the decrement probability equals its fraction unseen. The first draw decrements both. While $u+v\ge m$, at least one counter falls. The final sum is at most $m-1$. Conditional uniformity of the permutation now recovers the true marginals. Inclusion–exclusion gives the common probability.

## Limits

This couples sets, not the two arrival streams themselves. For integral expected counts summing to the horizon, split a type into equiprobable copies and merge after sampling. Conditional uniformity applies before merging. For arbitrary marginals a type seen with probability below one half immediately forbids full coverage.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Two random scan schedules could cover a block, but coverage does not guarantee contraction even for two replicas with identical updates. No direct use.
