---
name: Paired pentagons with distant equal-colour terminals
does: Separate unrestricted matching defect from the defect forbidding triple coverage.
use_when: A cubic gadget forces equal terminal colours while all internal routes are long.
kind: counterexample
field: Cubic graph theory
status: proved
checked: CHECKED the port contradiction, matching labels and even-cycle lower bound by hand.
source: https://hexagonmath.org/2612.08252v1 §§2–4 multipoles, construction of X and circuits
found: 2026-12-26
---

## Statement

PROVED construction with the input isolated. Let $h\ge14$ be even, $c=4$ or 5. Take a cubic fragment with $c$ dangling edges at distinct terminals, named $a_1,a_2,b_1,b_2$ and optionally $r$. Require a proper three-edge-colouring including the dangling edges, equality of the two $a$ colours in every such colouring, internal girth at least $h$, and terminal distances at least $h-c+1$. Then the following cubic graph has no three-edge-colouring, admits three perfect matchings missing six edges, and any triple of perfect matchings with no common edge misses at least $h/2$ edges.

Use four copies numbered 0 to 3. Make pentagons $(0,1,2,3,4)$ and $(5,6,7,8,9)$ and join vertices 0 and 5. Attach the four pairs of $a$ ends in order to $(1,2),(3,4),(6,7),(8,9)$. Pair $b_1$ ends across copies $02,13$, $b_2$ across $21,30$, and $r$ across $01,23$ if present.

## Why it works

CHECKED. Equal-colour attachments force edges $01,23,40$ of the first pentagon to have the same colour, impossible at 0. Use one gadget colouring with $a$ colour 3 identically in all copies. Assign all three matching indices to the joining edge $05$, indices 1 and 2 to $12,34,67,89$, and none to the other six pentagon edges. Labels partition the indices at every vertex.

Without triple coverage every defective vertex has multiplicities $(0,1,2)$. The edges of multiplicity zero and two alternate on cycles, and some defect is necessary. Any cycle leaving a copy uses an internal path plus at least three edges outside, since external endpoints are distinct. Its length is at least $h+4-c\ge h-1$, hence at least $h$ if even. The cycles avoiding every fragment are the two odd pentagons.

## Limits

The gadget supply uses a CITED large-girth snark construction. Deleting adjacent vertices whose deletion permits colouring gives the four ends. Unequal colours would extend back by parity. For five ends a neighbouring deletion that forbids colouring is needed as well. I did not verify the exact cyclic connectivity or the external lower bound making six optimal.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. This is an obstruction about exact graph covers.
- Fan–Raspaud conjecture (2026-12-26) — ARGUED stress test for any proposed bounded-defect repair of a triple. The obstruction does not rule out a triple with empty common intersection.
