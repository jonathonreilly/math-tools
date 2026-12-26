---
name: Bounded visits for signed permutation routing
does: Route prescribed pairs with zero net use of every letter at a cost independent of alphabet size.
use_when: Many local permutation corrections must have exactly balanced totals and bounded congestion.
kind: construction
field: Matroid theory
status: proved
checked: CHECKED by Codex on the quotient indices and telescoping visit budget.
source: https://hexagonmath.org/pdf/2612.08176v2 pp. 3–5, §2 Lemma 1, application pp. 7–9
found: 2026-12-26
---

## Statement

PROVED. Partition \(n\ge1\) slots into nonempty blocks. Each letter of a finite alphabet permutes the slots. For each slot draw the arc from its block to its image block, retaining loops and multiplicities. Inside a block movement is free. Traverse arcs in either direction, counting \(+1\) or \(-1\) in that letter's coordinate. Given ordered block pairs with at most \(m\) pairs per weak component, suppose walks joining the pairs plus arbitrary additional circulations can have total vector zero. Then they can do so with at most \(m+5n\) visits to each block. Count open paths including both ends, stationary paths once and circulations once per departure.

## Why it works

For each prefix of letters quotient its free abelian group by weights of closed walks across **all** components. Root paths give potentials in this group \(H\). Feasibility means connected endpoints and zero total potential difference. Translation by each generator permutes the multiset of slot potentials in each component. Thus \(g=|H|\) is finite and \(kg\le n\) for \(k\) components.

Undo the last letter. On old components its arcs form a balanced directed graph with largest component size \(r\le1+k-k'\), primes denoting enlarged data. Label an arc \(x\to y\) by \((h(x)-h(y),1)\) in \(H\times\mathbb Z\). Quotient by the group \(J\) of cycle sums to get the new group. Each component has a forward cycle of length at most its size, so \(k'g'\le kg\). Use simple paths forward or backward opposing the running last coordinate, keeping it within \(r-1\). Correct by signed fundamental cycles modulo one fixed forward cycle of length \(L\). CHECKED. Its label alone has index \(gL\), so at most \(q-1=gL/g'-1\) generator steps suffice. Pay the residual with the fixed cycle. Extra visits are bounded by
\[
(r-1)/L+(q-1)(1+r/L)\le3(k-k')+2(kg-k'g').
\]
Indeed \((q-1)r/L=(g/g'-1)r+(1-1/L)r\le kg-k'g'+r-1\). Prescribe entry-to-exit pairs in the old components. Both differences telescope down to stationary paths.

## Limits

The quotient is shared across components. Cancelling a prescribed path may require cycles elsewhere. This is a signed, integral assertion. The further matroid step charges gains on nearly tight sets to mixed exchange components. I did not check all the realization examples.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct application. A permutation model of replica routing would still have to preserve noncommuting ordered holonomies. Reverse two adjacent factors in a longer traced word as the first test.
- Rota's basis conjecture (2026-12-26). ARGUED, open as a repair idea. A one-copy argument needs congestion inside the available unit slack. The additive \(5n\) already fails that test.
