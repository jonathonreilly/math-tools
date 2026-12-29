---
name: Charging absolute loop sums to omitted crossings
does: Convert unsigned state complexity into signed intersections of two balanced flows, then charge them to the missing sites.
use_when: Oriented loops can be reversed independently and total algebraic intersection vanishes.
kind: bound
field: Virtual knot theory
status: proved
checked: CHECKED by Codex by the two-colour local calculation and counting orientations. Reidemeister invariance was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/arrow-polynomial-virtual-crossing.html §§2, 4–7, AS 3.12–13 using AS 2.55–57
found: 2026-12-28
---

## Statement

**CITED** [AS 2.55–57](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/arrow-polynomial-virtual-crossing-background.html#B59e83ce3), used in **PROVED** AS 3.12. Take a finite oriented link diagram in the plane. Mark a set \(V\) of crossings virtual. Go straight there, and at each remaining crossing choose either planar smoothing. Give zero weight to straight passages and to smoothings pairing incoming with outgoing. At a same-direction pair use, on the dart by which one arrives along the arc,
\[
w=(\text{oriented crossing sign})(+1\text{ over},-1\text{ under})(+1\text{ incoming},-1\text{ outgoing}).
\]
For each resulting loop take one traversal and its signed sum \(s_C\). Then \(\sum_C |s_C|/2\le |V|\). Isolated circles contribute zero.

## Why it works

**CHECKED**. Reversal negates the contribution because the two paired ends at a cusp have opposite over/under status. Orient each loop to make its sum nonnegative. Colour each arc by agreement or disagreement with the original orientation. Using the original orientations, both colours are balanced at every vertex. At a cusp smoothing each incoming pair contains one of each colour, as does each outgoing pair. If the two agreeing ends occupy the same original strand, the two cusp contributions add to twice the signed intersection of the colours, up to one global sign convention. If they turn to adjacent ends, the contributions cancel and the colours can be separated locally. At an orientation-preserving smoothing the colours also separate. Thus half the total on classical sites is the absolute value of their net intersection.

Closed planar cycles have zero total algebraic intersection. At a virtual crossing each colour continues straight and the local intersection costs at most one. This proves the inequality. Counting both directions instead gives the source's factor four.

## Limits

In the arrow state sum each loop contributes a variable indexed by half its reduced cusp length. The source relates this to the absolute sum. Cancellation can only reduce the maximal weighted degree. **PROVED**. On a nonempty virtual link that degree bounds the minimum virtual crossing count from below. Positive degree implies positive supporting genus, with no converse supplied. On a surface with nonzero homological intersections the planar cancellation needs a correction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Test an analogous count on a two-dimensional section of flux sheets. A pair of fundamental torus cycles already has intersection one with no omitted site, so the uncorrected periodic version fails.
