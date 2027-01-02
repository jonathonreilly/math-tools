---
name: Common spectral differences and spacing words
does: Recover the exact ambiguity of a hidden energy ladder from two unlabeled lists of transitions.
use_when: Transitions share one lower ladder and each upper level sees at most three adjacent levels.
kind: rigidity
field: Inverse spectral problems
status: proved
checked: Edge saturation, endpoint reconstruction and error diameter by Codex (hand check)
source: https://hexagonmath.org/2612.09511v1 §§1–2, 5, block and word theorems and stability
found: 2026-12-29
---

## Statement

PROVED. Let $e_1<\cdots<e_n$, $n\ge3$. Observe multisets of $u_j-e_i$ for $1\le j\le n$ and $v_j-e_i$ for $0\le j\le n+1$, both with $1\le i\le n$ and $|i-j|\le1$. The upper energies are arbitrary reals. Assume every equal absolute pair difference across lists uses a single upper index in each list. Then precisely the positive spacing words having the same letter counts and ordered adjacent-pair counts as $d_i=e_{i+1}-e_i$ can occur.

If those counts specify a unique word, let $\gamma$ be the minimum separation of distinct spacing values (infinite for one value) and $\Delta$ the smallest discrepancy between cross-list absolute pair differences when at least one pair crosses upper indices. If both lists of another realization match bijectively with maximum error $\epsilon$ after offsets, $4\epsilon<\min(\gamma,\Delta)$, then
$$\|\tilde d-d\|_\infty\le2\epsilon,\qquad \min_c\|\tilde e-e-c\|_\infty\le\lceil(n-1)/2\rceil\epsilon.$$

## Why it works

CHECKED. Join occurrences whose absolute difference occurs in the other list. Every within-block pair appears since its lower indices are at most two apart. Separation gives exactly $3(n-2)+2$ edges. Every competing partition forces this many edges and must coincide. Sort triples downward to read ordered adjacent spacings. Doubles supply the multiset of endpoints. Twice each letter count equals incoming plus outgoing pair counts plus endpoint multiplicity. Conversely assign triples and doubles to matching positions and translate each upper level freely. Euler trails in the directed pair multigraph encode the ordering ambiguity.

At positive error each paired distance comparison moves by at most $4\epsilon$. Edge saturation still holds, and rounding each competing spacing to the unique nearby true value recovers the word. The errors in ground levels differ by at most $2\epsilon$ for indices one or two apart. Chain such steps and center the resulting range.

## Limits

Coincident lines must retain multiplicity. For losses with one full ordered list see [the rectangle test](rectangle-ladder.md). I did not audit isotope data, erasure extremizers or fitted profiles.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use. A finite set of transition frequencies with unknown multiplicity and no uniform separation cannot exclude unseen low states.
