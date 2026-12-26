---
name: Counting nested crossings with two progress coordinates
does: Multiply path complexity lower bounds despite arbitrary backtracking and reuse of physical intervals.
use_when: A path can avoid a costly segment by leaving the phase in which that cost was proved.
kind: bound
field: Polyhedral geometry
status: proved
checked: Codex checked disjoint trimming, escape alternatives and the recurrence by induction.
source: "[Episode traversal](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Superpolynomial-graph-diameter-of-simple-polytopes-November-24-2026/build/sections/transfer.tex#L212-L264) · [Nested crossing proposition](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Superpolynomial-graph-diameter-of-simple-polytopes-November-24-2026/build/sections/recursion.tex#L83-L148)"
found: 2026-12-26
---

## Statement

PROVED, abstracted. A continuous path with a fixed finite segmentation traverses $N$ disjoint ordered intervals of a real coordinate $x$. Within each traversal trimmed to its interval, orient it from low to high. Assume some continuous reading $w$ crosses $q\ge1$ disjoint ordered triples of closed windows from below to above, with strict gaps. Three closed intervals in $x$ cover the episode, ordered early, middle, late, with both left and right endpoints strictly increasing and consecutive interiors overlapping. Mark a closed nondegenerate subinterval inside each consecutive overlap.

For each triple, crossing its first, second or third window while staying in the corresponding phase costs at least $A\ge0$ original interior breaks. Every traversal of either marked overlap in either direction contains a child episode with the same guarantees, down to depth $g\ge1$ counting the root. At the bottom each marked traversal costs $R\ge0$ interior breaks instead. Then the path incurs at least
$$N\min(qA,Rq^g)$$
interior breaks. Each traversal hypothesis must apply to every eligible subpath, with its inherited segmentation.

## Why it works

CHECKED. In $w$ trim from the last hit of a triple's left end before the first hit of its right end. These pieces have disjoint parameter interiors. If the $x$-range stays in one phase, trim again to its window. Otherwise it extends left of the middle phase and beyond the early phase's end, or right of the middle phase and before the late phase's start. It crosses a marked overlap. Trimming there creates no new interior breaks. Count even repeated visits to the same overlap separately. The per-episode guarantee is $E_0=R$, $E_t=q\min(A,E_{t-1})$. Solve and repeat the trimming in $x$ across root episodes.

## Limits

The source realizes $A=D_*/2-1$ by projecting and straightening a crossing with inner cost $D_*$. Sharing clocks without multiplying facets is a separate construction. I did not verify the scheduler, numerical estimates or perturbation to simplicity. Counting physical levels without path-parameter disjointness can overcount.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. For a proposed coupling interpolation, test whether each visit consumes disjoint positive variation in a uniformly bounded quantity. Reversible retracing alone creates arbitrarily many visits with zero net change.
- Polynomial Hirsch question (2026-12-26) · CITED application in this manuscript. The relevant comparison is the crossing cost against the total number of inequalities, including all child systems.
