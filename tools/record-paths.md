---
name: Alternating record paths for order similarity
does: Build nested collision events whose probabilities never exceed normalized longest common subsequence length.
use_when: Two orders must agree on a test without either algorithm seeing the other order.
kind: construction
field: Randomized algorithms
status: proved
checked: CHECKED by Codex via inversion exclusion and a conditional maximum calculation
source: https://arxiv.org/pdf/2612.40672 Algorithm 1 and Lemmas 13–15, §§7–8
found: 2026-12-26
---

## Statement

PROVED. On two permutations of the same $n$ distinct labels share independent uniform start $z$, test $y$ and independent uniform random priority orders for $d\ge1$ rounds. Start at $z$, read forward, then backward, alternating. In each round fail if $y$ precedes the current start. Otherwise take the first label at or beyond $y$ that sets a strict priority record from the start inclusive, failing if absent. It becomes the next start. Output the whole endpoint path on ending at $y$, otherwise a failure tagged by the full input. With $p_d$ the probability of equal outputs and $k$ the common subsequence maximum,
$$1/n\le p_d\le p_{d+1}\le k/n.$$
For a step from $u$ past $y$ to $v$ in both oriented orders, with $u<y\le v$ and $4|[y,v)|\le |[u,v)|$ in each, the joint transition has probability at least $1/(2|[u,v]_1\cup[u,v]_2|)$.

## Why it works

CHECKED. For distinct inputs fix everything but the test. Two successful common paths for inverted tests would start together. At their first divergence the two next records would have opposite priority order across the two lists, impossible. Thus colliding tests are a common subsequence. Hitting the test is absorbing, and $y=z$ always works. For the transition first require $v$ to win the union. Conditional on that win, in either list the preceding maximum lies in its last short interval with probability at most $1/4$. A union bound suffices.

## Limits

ARGUED. A common failure symbol breaks the bound. Path probabilities multiply only with fresh priorities per round. No short description of failure or sharp depth bound is asserted here.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. Center flux classes are not input orders.
