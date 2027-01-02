---
name: Reconstruction of Delone symmetries from one expanding window
does: Recover orbit representatives and generators without an input unit cell.
use_when: Only a single centred observation and bounds on the covering radius and orbit count are available.
kind: local-to-global
field: Discrete geometry
status: proved
checked: Codex checked representative reach, stabilizer matching and the unconditional quadratic radius alternative under the promises.
source: https://hexagonmath.org/2612.09421v1 § Reconstruction from one expanding window, window.tex lines 22–180 and recognition.tex propagation lemma
found: 2026-12-29
---

## Statement

**PROVED.** Let X be a Delone set in \(\mathbb R^d\) with d≥1, meaning uniformly discrete and relatively dense, with known positive covering bound U and at most m≥1 site orbits under its full isometry group. Given exact pointed closed patches at one site o in common coordinates and exact real arithmetic with comparisons, one can compute representatives and a finite generating list. It suffices to make one query of radius
\[
 2mU+16(md+1)U+2U(5md^2+m).
\]
The paper obtains an adaptive \(O(mdU)\) radius using a deeper chain-length estimate.

## Why it works

**CHECKED.** The graph joining sites within 2U is connected by covering a segment with closed U-balls. Its orbit quotient has at most m vertices. Lifting simple paths puts representatives in \(P=C_o(2(m-1)U)\). At t=2U,4U,… compare the partitions of P by pointed congruence at t and t+2U, and compare the stabilizers at each site as actual sets of isometries. Test images of a spanning basis by enumerating target tuples. Stop when both stabilize. Every t-match then extends to t+2U by correcting an existing larger match by a stabilizer. Propagation along paths, also for the inverse, makes it global. Include representative stabilizers and one match from a representative to each neighbour of each representative. Lifting paths again generates all site images, and stabilizers remove the remaining ambiguity.

The separation proposition excludes nonidentity stabilizers within 1/8 of identity at radius \(16(md+1)U\). The paper intersects the fixed spaces of nearby small stabilizers. Commutativity yields nonempty intersections. Across m representatives a proper initial space forces a simultaneous plateau within md steps. Neighbours then share one proper space, contradicting relative density since site distances to it take finitely many values. Once separated, packing radius-1/16 balls in the matrix norm gives group order ≤ \(17^{d^2}\), so fewer than \(5d^2\) strict drops per representative. There are at most m−1 type splits.

## Limits

The observed radius at step t is \(2mU+t+2U\), covering neighbours too. The promises cannot be inferred from the window. A single extra half-integer far outside a lattice patch breaks periodicity. I did not independently verify the sharper linear group-chain estimate.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Gauge orbits are not a bounded finite catalogue of equally weighted patch types. Approximate stabilizer equality would need quantitative propagation.
