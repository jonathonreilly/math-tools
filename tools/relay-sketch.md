---
name: Recovering missing cluster members by relay sketches
does: Discover nonneighbors of a leader and assign disjoint relays with near-linear total traffic.
use_when: Dense clusters are known locally but no node has the complete membership list.
kind: construction
field: Distributed graph algorithms
status: proved
checked: CHECKED the true and false score bounds and the Hall union bound by hand.
source: https://arxiv.org/pdf/2612.37184v1 §5, Lemmas 11–12, pp. 21–24
found: 2026-12-28
---

## Statement

PROVED. In a simple $n\ge2$ vertex graph of maximum degree $\Delta\ge1$, take disjoint nonempty clusters with $|C|\le(1+\epsilon)\Delta$ and every member having at least $(1-\epsilon)\Delta$ neighbors there, fixed $0<\epsilon<1/5$. Nodes know $n,\Delta$, neighbor IDs and their own membership. Members know the cluster label and leader ID. Assume distinct IDs in a known universe of size at most $n^a$, constant $a$, and fresh shared independent bits. Each directed edge can carry $O(\log n)$ bits per synchronous round. For any fixed $c\ge1$ all leaders can learn their lists in four rounds with correctness and $O(n\log^2 n)$ total bits jointly with probability at least $1-n^{-c}$. When $\Delta\ge K\ln n$ for a sufficiently large constant, the same asymptotic cost and failure guarantee in constant rounds allow distinct two-hop relays for nonneighbors. Then one packet per member can be gathered or distributed in two rounds.

## Why it works

Query neighbors for labels in two rounds. Let $R$ be the leader's cluster neighbors and $W$ the remaining nonleaders. Then $|W|\le2\epsilon\Delta$, $|N(x)\cap R|\ge(1-3\epsilon)\Delta$ for $x\in W$. For every leader, receiver and candidate ID draw $b=\lceil12(c+a+4)\ln n/(1-5\epsilon)^2\rceil$ independent bits of mean $1/\Delta$. Members in $W$ probe each neighbor only for a nonzero string. Relays OR the retained same-cluster strings and forward one vector. Score each candidate by the total matching ones with its strings. CHECKED a true ID dominates a binomial of mean at least $(1-3\epsilon)b$, while a false ID has independent score summands of total mean at most $2\epsilon b$. Threshold halfway and use Chernoff plus a union bound. Each sender expects at most $b$ probes.

For routing, sample possible relay edges independently at $K'\ln n/\Delta$, probe actual edges and encode each relay's subset of the leader's now short candidate list by the sum of fresh independent binary vectors of length exceeding list size by $(c+O(1))\log_2 n$. Recover by linear independence. A size-$s$ Hall witness confined to $s-1$ relays would miss at least $s(1-5\epsilon)\Delta$ edges. Its probability beats $n^{2s}$ choices for large $K'$.

## Limits

Local enumeration may be expensive. The sketches require public randomness independent of cluster formation. I did not check the global coloring schedule or all constants.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. These routing savings do not bound the number of transfer states.
