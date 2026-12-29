---
name: Filtering bracket coefficients by rank plus genus
does: Recover a prescribed outer coefficient using only spanning ribbon subgraphs of bounded rank plus genus.
use_when: The number of boundary loops controls degree but many smoothing choices cancel.
kind: counting
field: Ribbon graphs and knot polynomials
status: proved
checked: CHECKED by Codex. Derived an exact coefficient formula from the state dictionary and checked a cancellation on one loop.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jones-ribbon-graph-turaev-genus.html — §§4–6, HU 1.50–53, 2.5 and 2.8–11
found: 2026-12-28
---

## Statement

PROVED in the paper. For a nonempty classical diagram with $c$ crossings, form the all-$A$ ribbon graph by thickening each all-$A$ circle to a vertex disc and attaching a band at each crossing where switching to $B$ changes the boundary pairing. Use the orientable ribbon structure of the all-$A$ construction. For each spanning edge set $F$, put $V=s_A$ (number of discs), $j(F)$ the component count including isolated discs, $r(F)=V-j(F)$, $g(F)$ the sum of capped genera and $b(F)$ the boundary count. The corresponding term in the bracket is $A^{c-2|F|}(-A^2-A^{-2})^{b(F)-1}$.

CHECKED corollary. With $M_0=c+2V-2$ and $h\ge0$ integral,
$$[A^{M_0-4h}]\langle D\rangle
=\sum_{r(F)+g(F)\le h}(-1)^{b(F)-1}
\binom{b(F)-1}{h-r(F)-g(F)}.$$
Take out-of-range coefficients as zero. This also applies to disconnected diagrams.

## Why it works

CHECKED. Euler characteristic gives $b(F)=2j(F)-V+|F|-2g(F)$. The top degree of that state is exactly $M_0-4(r(F)+g(F))$. Expanding the remaining factor $(1+A^{-4})^{b(F)-1}$ proves the formula. Both costs are nondecreasing under adding bands, so one may prune a branch as soon as the budget is exceeded. If no edge is a loop, only the empty subgraph reaches the top. Repeat from all-$B$ for the bottom. For connected diagrams adequate at both ends this gives Jones span $c-g_T$ in $t$, with $2g_T=2+c-s_A-s_B$.

## Limits

For one disc with one untwisted loop band, both states have cost zero and their top coefficients cancel. The filter may leave exponentially many subgraphs. I did not verify the diagram-code construction, signed virtual extension or decomposition at genus zero.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, failed as a uniform suppression argument. Even arbitrarily many disjoint noninterlacing loop bands on one vertex have zero cost. In a Wilson surface enumeration this grading alone would give no penalty for their area or number. A large-rank group expansion also lacks a small rank parameter at SU(2).
- Jones unknot detection (2026-12-28) · ARGUED. For a hypothetical trivial polynomial, test both predicted outer sums for survival at different exponents. Either end can cancel in an inadequate diagram.
