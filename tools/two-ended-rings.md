---
name: Two-ended Chinese rings distance
does: Compute the shortest clearing time by minimizing two Gray ranks plus a residual cost for at most two rings.
use_when: Local reversible moves are available at either end and a change propagates only as far as the first occupied site.
kind: counting
field: Combinatorial reconfiguration
status: proved
checked: CHECKED by Codex on the cut recurrence, singleton and adjacent-pair corrections and a crossing move
source: https://hexagonmath.org/2612.08294v1 §6, from colours to rings and exact distance
found: 2026-12-26
---

## Statement

PROVED. For \(S\subseteq[1,n],\ n\ge1\), a left move toggles 1, or toggles \(\min S+1\) if defined and within range. Allow reflected moves on the right too. Set \(L_0=R_{n+1}=0\). For \(j=1,\ldots,n\) define \(L_j=L_{j-1}\) when \(j\notin S\), and \(L_j=2^j-1-L_{j-1}\) otherwise. Compute suffix ranks \(R_i\) by the reversed recurrence with length \(n-i+1\). The distance to the empty set is the minimum of
\[
 \begin{array}{ll}
 L_j+R_{j+1} &0\le j\le n,\\
 L_{p-1}+R_{p+1}+\min(2p-1,2(n-p)+1)&p\in S,\\
 L_{p-1}+R_{p+2}+\min(2p,2(n-p)) &p,p+1\in S .
 \end{array}
\]
For a proper three-color word of length \(n+2\), encode \(i\in S\) when letters \(i,i+2\) differ. Endpoint Kempe swaps exchange two colors along the maximal incident two-color component. For distinct words with the same two observed endpoint colors, shortest common-command distinguishing length is one plus the smaller clearing distance.

## Why it works

The one-sided inverse Gray rank changes by one at each nontrivial move within its interval and can descend all the way to zero. Clear two outer intervals independently. An isolated ring shifts by creating its neighbor from the far end and deleting the original from the near end, costing two. An adjacent pair costs one plus the cheaper singleton. Conversely the minimum is 1-Lipschitz. Compare each candidate after a move to the same cut before it or to the singleton or pair left when the move crosses that cut. Reflection handles right moves.

## Limits

CHECKED. For a left toggle at \(a+1\) with \(a=\min S>j\), the new cut cost is \(2^{n-a}+R_{a+1}(S)\). The old singleton candidate at \(a\) costs at most \(2(n-a)+1+R_{a+1}(S)\), at most one more. For a pair, \(1+\min(b_p,b_{p+1})=\min(2p,2(n-p))\) with \(b_p\) the singleton cost. Before alternation the far endpoint is unchanged by a near action, and the alternating word first permits a through swap. The rule requires observation of both endpoints. I did not check the later extremal enumeration.

## Tried on

- Reconfiguration diameter questions (2026-12-26) — Check if every crossing can be repaired by one of these two residual states. A move skipping the first occupied site changes the distance.
- Yang–Mills — No endpoint control of this type identified.
