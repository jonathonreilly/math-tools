---
name: Colour-sum marking with a hard local cap
does: Randomly mark faces with a controlled marginal while bounding their number in every possible containing set.
use_when: Independent sampling gives good expected coverage but even one badly overloaded row is too costly.
kind: counting
field: Extremal set theory
status: proved
checked: CHECKED (Codex) by conditioning on the target and the number of omitted positions. No global packing estimates used. All 336 joint checks for $2\le k\le7$, $2\le q\le4$ passed by direct enumeration of colours and targets for all legal $t,b$.
source: https://github.com/Javilop/erdos-719-packing-bound/blob/9fe8702739bab35d793ebe7be0ee103bd570ef4d/paper.pdf p. 4, Lemma 4
found: 2026-12-28
---

## Statement

PROVED. For finite ground set, $q\ge2$, $1\le t<k$ integers and $p=1/q$, one random set of $(k-1)$-faces marks at most $t$ faces of every $k$-set simultaneously. The marginal lies in $[p(1-q\Pr(\operatorname{Bin}(k-1,p)\ge t)),p]$. The probability of marking all $b$ specified faces of one $k$-set, $1\le b\le k$, is at most $\min(p^b,(t)_b/(k)_b)$ with falling factorials.

## Why it works

CHECKED. Assign independent uniform colours in $\mathbb Z/q$ to the points and draw one independent uniform target. Mark exactly faces summing to target with every colour count below $t$. A union bound gives the marginal. Omitted positions must all have the same colour, determined by the full sum minus the target. Once one face qualifies no colour occurs more than $t$ times in the full set. Prescribed omitted colours match with probability $p^{b-1}$ and then the target costs $p$. Exchangeability conditional on the number marked gives the other bound.

## Limits

CHECKED. A negative lower endpoint is vacuous. The joint estimate concerns faces in one row only. A common target correlates other tests.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no comparable clique of all one-point omissions in a Wilson expansion.
- Erdős 719 (2026-12-28) — PROVED use in §4 to spare rows with more than $t$ owners from later repairs.
