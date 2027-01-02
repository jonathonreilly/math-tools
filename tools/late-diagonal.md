---
name: Choosing edge patterns after vertex colours are revealed
does: Realizes a bounded template of off-diagonal blocks after arbitrary diagonal data have been assigned.
use_when: Pair interactions can be prescribed first but self terms are revealed too late to plan the construction.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: CHECKED by the reader for quantifier order, disjoint placements and the duplicate block calculation.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-three-torsion-draft-C.pdf §6 Proposition 6.1 step 1 pp. 12–13
found: 2026-12-26
---

## Statement

PROVED (finite selection step). Fix finitely many types, finite nonempty palettes for vertices and edges, and a fixed pattern size bound $d$. On $n$ labelled vertices of each type, for all sufficiently large $n$ there is a colouring of the complete graph's edges such that **for every later vertex colouring** one can choose one vertex colour per type and then realize every typed edge pattern of size at most $d$ on vertices of those colours, by a type-preserving injection. A reverse direction may carry a prescribed involution of the forward colour.

## Why it works

CHECKED. Demand universality inside all subsets of size at least $n/q$ in each type for $q$ possible vertex colours. In a fixed such collection each $s$-point pattern, $s\ge2$, has order $n^s$ placements. Choosing one destroys only $O(n^{s-2})$ sharing an edge. Hence there are order $n^2$ independent trials with constant success probability for uniform independent edge colours. Failure costs $\exp(-\Omega(n^2))$, dominating the $\exp(O(n))$ choices. Take the most common vertex colours.

In the draft colours are diagonal blocks modulo scalars. For two identical actual self blocks $U$, specifying mutual block $B-U$ gives the desired $B$ on equal coordinates and $2U-B$ on differences. In odd characteristic one can isolate the latter by adjoining an auxiliary block with system $((2U-B)x+y,x)$, whose inverse has zero upper left block.

## Limits

This is existence for fixed palettes and size. In the application scalar diagonals remain constrained by a zero-row equation. I did not verify the arithmetic realization or the complete auxiliary system.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Wilson interactions on distant links cannot be prescribed as independent edge colours.
