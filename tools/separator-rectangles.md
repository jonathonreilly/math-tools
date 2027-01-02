---
name: Binary rectangle tests on a join tree
does: Decompose a binary function passing mixed-difference tests into disjoint local events.
use_when: Local Boolean contexts overlap along a tree and a global event must be reconstructed.
kind: logic
field: Partial Boolean algebras
status: proved
checked: Codex hand-checked the leaf removal and the opposite-side product obstruction.
source: https://hexagonmath.org/2612.09445v1 § Recovering the reflection from states on a tree, binary decomposition lemma (lines 1339–1396)
found: 2026-12-29
---

## Statement

**PROVED.** Take a finite tree of finite Boolean blocks with a common unit and intersections that are Boolean subalgebras of both blocks. Each event shared between two blocks must occur along their whole path. Use as sample space all tuples of block characters (Boolean maps to two points) agreeing on adjacent intersections. A binary function on this space is a sum of indicators of pairwise disjoint block events iff for each cut edge and fixed character of its intersection it has zero mixed difference
\[
 f(y,w)+f(y',w')-f(y',w)-f(y,w')=0
\]
on every rectangle of left and right choices. If a finite family passes, and all pairwise products pass too, every Boolean combination passes.

## Why it works

**CHECKED.** The two sides glue freely over the chosen character. The identity splits the function into a sum of two real functions. Two varying summands yield at least three values by taking minima, maxima and one mixed pair. At a leaf, take the union of separator atoms on which the leaf varies. There the answer is a leaf event. Extend it by zero and remove it. The binary remainder descends to the smaller tree. Lift each smaller rectangle by extending the leaf on its neighbour's side to preserve the tests. Induct. Two functions varying on opposite sides have product mixed difference equal to the product of nonzero differences, so the family must use one side per fibre.

## Limits

The finite specialization needs no topology. The paper's infinite version uses clopen separation and character extension, not rechecked here. On cyclic covers agreeing on one intersection need not allow all crossings.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Cutting one bond on a periodic lattice leaves other paths connecting the sides. Even a full separator does not turn a real transfer kernel into a binary event.
