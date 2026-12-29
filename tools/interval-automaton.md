---
name: Certifying interval partitions by a multiset automaton
does: Verify unique coverage and two rank guarantees for every input length by finite transition checks.
use_when: A wildcard encoding produces overlapping candidate subcubes and multiplicity matters.
kind: computation-to-proof
field: Combinatorics and automata
status: proved
checked: CHECKED by Codex by summing potentials and deriving the ceiling identity
source: https://hexagonmath.org/2612.09561v1 pp. 12–15, Definitions 5.3 and 6.1, Propositions 5.5 and 6.2
found: 2026-12-28
---

## Statement

**PROVED.** Fix \(d\ge1\). Use a finite deterministic partial automaton with start \(s\), accepting states and labels \(0,1,*\). Supply nonnegative integer potentials \(l,w\) and offset \(o\). Require
\(l(s)\ge d,\ w(s)\ge d(d-1)+o\), and \(l=0,w\le o\) on accepting states. Every live edge \(i\xrightarrow{a}j\) must satisfy
\[
 l(i)\le l(j)+[a=1],\qquad w(i)+1\le w(j)+(d+1)[a\ne0].
\]
Certify a finite list of rows \((Q,u)\), initially \((\{s\},0)\), with \(Q\) a multiset of states. For bit \(b\) the next row must contain exactly all live \(b\)- and wildcard successors with multiplicity and counter \(\min(d,u+b)\). Require exactly \([u=d]\) accepting occurrences at each row. Then for every \(n\ge d\), accepted length-\(n\) ternary words partition binary strings with at least \(d\) ones into intervals with at least \(d+\lfloor(n-d)/(d+1)\rfloor\) nonzero or wildcard positions. For just lengths \(n\equiv d\bmod(d+1)\) track the residue and require one accepting occurrence only at that residue with \(u=d\).

## Why it works

**CHECKED.** A word denotes the interval between its forced ones and its nonzero positions. Following both compatible labels counts every covering word, even when the destination states coincide. Summing potentials forces at least \(d\) ones and \((d+1)|U|\ge n+d(d-1)\). The ceiling equals the claimed top bound. This excludes all lighter strings independently of acceptance counts.

## Limits

Finding a finite closed row list is extra work. Deduplicating states can silently turn a double cover into apparent uniqueness. I did not replay the degree-three transition table.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Untested as a way of verifying a scale recursion once a finite set of states and rigorous potentials exist. Test closure under both refinements and exact multiplicities. An omitted continuum of actions would invalidate the certificate.
- **ARGUED** Stanley depth conjecture for squarefree Veronese ideals (2026-12-28) — worked at degrees one to three in the source, with an extra extension step for degree three. A search failure at a fixed state count is inconclusive.
