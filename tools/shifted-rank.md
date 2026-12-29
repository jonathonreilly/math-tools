---
name: Detecting returning participants by shifting the rank
does: Turn many distinct threshold crossings into a large change between endpoints at one of two nearby ranks.
use_when: Pairs cross at most once but elements can leave a selected set and return many times.
kind: counting
field: Discrete geometry
status: proved
checked: Codex proved the single-crossing version with ceiling rounding and checked endpoint charging.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/main.pdf (§2, activity, endpoint distance and greedy batches) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-saving-for-planar-halving-lines-September-25-2026/build/sections/finite.tex#L61-L125
found: 2026-12-28
---

## Statement

PROVED for a planar projection sweep with floor rounding. CHECKED extension. Consider a sequence of strict total orders on the same \(N\) objects such that each pair reverses order at most once. Let \(M_k\) be the first \(k\) objects. On a time interval count all distinct objects whose membership in \(M_k\) changes at least once. If this count is at least an integer \(b\ge1\), put
\[
 a=\lceil b/2\rceil,\quad c=\lfloor(a-1)/2\rfloor,\quad d=\lceil b/4\rceil .
\]
At some feasible rank among \(k+c,k-c\), the endpoint sets have distance at least \(d\), where distance is the number gained, half the symmetric difference. The same two ranks suffice for every such interval.

If consecutive states are adjacent swaps, at each feasible rank start from the first state and repeatedly close a batch at the first state of distance \(\lceil d/2\rceil\) from the last batch start, which then becomes the new start. The number of pairwise step-disjoint qualifying intervals is at most the total number of complete batches at the two ranks, counting each distinct rank once.

## Why it works

At least \(a\) active objects start outside or at least \(a\) start inside. In the outside case take \(E\) initially first \(k+c\), feasible because \(N-k\ge a\). At least \(a-c\) active outsiders start beyond \(E\). Each at some time enters the first \(k\), passing at least \(c+1\) members of \(E\). These pairwise reversals persist. If all these outsiders finish in the first \(k+c\), the distance is at least \(a-c\). If one finishes outside, the \(c+1\) members it passed finish outside as well. The minimum of the two bounds is \(d\). Reverse the orders and use complements in the inside case.

If an interval contains no batch end strictly after its start and up to its end, both endpoints are at distance at most \(\lceil d/2\rceil-1\) from the same batch start. The triangle inequality contradicts distance \(d\). Charge to the end step, which cannot be charged twice.

## Limits

Only the batching step needs unit changes of distance. With two reversals, swapping the middle adjacent pair and immediately undoing it defeats the endpoint claim. The estimate concerns distinct participants. To count all crossings one still needs a packing argument, such as the paper's exchange graphs and [boundary flow](strip-activity.md).

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Transfer eigenvalues along a varying coupling have no supplied single-crossing order. Two repeated reversals already break the test.
- Planar \(k\)-sets and allowable sequences (2026-12-28) — PROVED for projection orders. ARGUED for further improvement. Check whether the geometric bound for the resulting batches uses straight segments essentially before applying it to general pseudolines.
