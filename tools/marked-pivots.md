---
name: Counting first-span marks under movable insertions
does: Bound the number of possible first-span labelings independently of the length of a fixed timeline.
use_when: A small set of generators is inserted at data-dependent times into a spanning sequence.
kind: counting
field: Matroid theory
status: proved
checked: CHECKED by Codex via deletion of redundant occurrences and the last-support sign representation
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/One-Sample-Suffices-for-Matroid-Prophet-Inequalities-against-an-Almighty-Adversary-September-23-2026/final.pdf §5, marked pivots and encoding residual sets
found: 2026-12-22
---

## Statement

PROVED · In a finite matroid, fix $n$ nonloops to test and a spanning ordered list of occurrences marked with bits. Also fix at most $s$ additional occurrences. Labels may repeat. Interleave the latter anywhere in any order with any bits, preserving the old order and old bits. Give each test the mark of the first occurrence after which it lies in the span. The number of possible output strings is at most
$$
 4^s\sum_{j=0}^s {n\choose j}.
$$

## Why it works

CHECKED · Remove old occurrences spanned by old predecessors. The old basis prefixes $B_i$ and the set $A$ of movable occurrences give drops $r(A\mid B_{i-1})-r(A\mid B_i)\in\{0,1\}$ summing to at most $s$. Only a drop permits omission of that old basis element by interleaved greedy selection. Choosing omitted old and retained movable occurrences gives at most $4^s$ bases.

For one basis each test has a unique minimal spanning subset, since submodularity makes intersections of spanning subsets of an independent set still span that test. Its last member decides the mark. Give retained old occurrences absolute scores $2^{j(s+1)}$ starting at $j=1$, signed by mark. Fit movable scores at unused powers in their gaps, before or after. The last magnitude dominates the sum of all earlier ones. Outputs are thus strict signs of $n$ affine forms in at most $s$ variables. The region recurrence $R(n,s)\le R(n-1,s)+R(n-1,s-1)$ gives the sum.

## Limits

PROVED · To encode a residual, intersect two such outputs, one for valid birth times and one for being unspanned after adding competitors and rank witnesses. Multiply the two bounds and count choices of movable labels separately. Their identities must be fixed for the single bound. I did not check the final numerical prophet constant.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. The linearized cycle space has this structure but noncommuting holonomies are not recovered by ordinary cycle span. Test connectors with identical cycle incidence and different conjugations.
- Matroid secretary problem, ARGUED · Test whether a sampled filtration admits a sparse set of new generators per weight layer. A linear fraction of movable labels can erase the counting gain.
