---
name: Cycle factorial moments by rotating closing paths
does: Bound joint cycle counts even when previously exposed paths can determine the last steps of a cycle.
use_when: Each forced endpoint has a unique route and small sets of routes have a deterministic encounter bound.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Recounted rotations of distinguished cycles and derived the threshold integral and factorial powers (Codex, by hand)
source: OpenAI 238 [§§3–4, encounter lemma and distinguished cycle slots](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Partition a finite set into blocks of $n=2^r$ points. In each block independently perform a binary cube sweep, with one fair independent swap decision per edge of the current coordinate, each coordinate used once. Allow arbitrary fixed permutations before and after the parallel sweeps. For a fixed set of at most $k$ points let $F_j$ count cycles of length $j$ wholly in it. For finitely supported nonnegative integers $a_j$, $A=\sum_j a_j$, with falling factorials,

$$
 E\prod_j (F_j)_{a_j}\le (k/\sqrt n)^A\prod_j j^{-a_j/2}.
$$

Consequently $\log E q^{\sum F_j}\le(k/J)\log q+2qk\sqrt{J/n}$ for $q\ge1$, integer $J\ge1$.

## Why it works

CHECKED. Explore distinguished cycles in increasing length. Guess one start per slot. A closing query has conditional probability zero or $2^u/n$, with $u$ previously seen switches on its unique required route. Thus success weighted by $n^A2^{-U}$, $U=\sum u$, has expectation at most one per guess.

Rotate the starts independently on each realized collection. Give every path on a $j$-cycle weight $1/j$. Cross-cycle meetings cost the minimum weight in expectation and within-cycle meetings cost at most twice that. The sum of the minima is at most $Ar/2$ by integrating the degree bound $r$ on weight superlevel sets. The extra cost inside a $j$-cycle is at most $(\log_2 j)/2$. Indeed $j$ paths share at most $j\log_2 j/2$ switches by splitting on the last bit, charging $\min(a,j-a)$ at that split and using binary entropy concavity. Jensen now lower bounds the sum of weights over $\prod j^{a_j}$ rotations by $n^{A/2}\prod j^{a_j/2}$, including $n^A$. Compare with $k^A$. Expand $q^{F_j}$ in falling factorials up to $J$ and count long cycles deterministically.

## Limits

ARGUED. The closure must be predictable when queried. Starts are averaged after the counting identity, never chosen with hindsight inside a conditional probability. I did not check the summation across dependent network heights. For one reflected sweep the paper encodes a pair of injections by alternating paths and cycles, with two child colorings per component. The density has factor $(N)_k/N^k$ as well as a factor two per cycle. Dropping the factorial correction can erase the gain.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, no immediate use. A routed flux expansion would need a unique closing route or a bound on its alternatives. A single plaquette detour of comparable weight tests failure of uniqueness. The shared-switch bound would also have to survive repeated traversals.
