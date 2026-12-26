---
name: Reconstructing affine incidence graphs up to a shift
does: Reduce all graph mates under a bounded pebble game to right-hand sides modulo common coordinate flips.
use_when: Small constraint blocks overlap on named bit pairs and one must classify every possible mate.
kind: rigidity
field: Finite model theory
status: proved
checked: Codex checked the general incidence argument, including the leaf count and the orbit criterion.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-complexity-of-identifying-a-graph-by-Weisfeiler-Leman-refinement-September-25-2026/paper.pdf §3, reconstruction and global offsets, §7, acceptance
found: 2026-12-26
---

## Statement

PROVED for the paper's blocks. CHECKED general version. Use a finite nonempty set of bit coordinates, each represented by two vertices of its own color. For each block $B$ on a subset of coordinates, use a fresh color and one vertex for each vector of a nonempty affine coset $a_B+V_B$ over $\mathbb F_2$ on that subset. Join it exactly to its specified bit values. Take $N$ base vertices in total. Encode positive integer color $j$ by attaching $j(N+1)$ private leaves per base vertex and forget colors.

If Duplicator wins the bijective game with at least $\max(2,\max_B(2|B|+|V_B|))$ pairs, any mate is of this form with possibly different $a_B$. $|V_B|$ counts vectors, including zero. In each round free one slot, announce a bijection, then allow any source vertex to be selected for that slot. All placed pairs must induce a partial isomorphism. Two such graphs are isomorphic iff a single bit string $x$ satisfies $x|_B\in a_B+a'_B+V_B$ for every block.

## Why it works

CHECKED. A surviving position with a spare pair preserves degrees by probing all neighbors. Intervals $[j(N+1),j(N+1)+N-1]$ distinguish colors. To preserve the degrees of new vertices even at the last placement, release a different pair next. Hence the number of degree-one neighbors of each base vertex is determined. These account for every leaf. Probe each forbidden pair of colors, then occupy an entire block and all its bits. Equal class sizes exhaust those colors. Give each target pair arbitrary fixed labels. Local permutations translate the legal vectors block by block. A global isomorphism translates with the same flips everywhere, exactly the stated condition.

## Limits

Meeting the local coset description does not guarantee game equivalence. The proof uses named coordinate and block colors. In the manuscript the largest square needs at most $16+10$ slots. I did not check the whole machine compilation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No pressure estimate. Center flips on overlapping plaquettes suggest a discrete consistency check, but even exact determination of all allowed signs leaves continuous holonomy integrals free.
