---
name: Incidence forests for repeated path labels
does: Encode equality patterns of segments by endpoints after quotienting a small rank of exceptional relations.
use_when: Long words have many repetitions, each move has one direction, and counting must be uniform in its step length.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED by Codex by hand for quotient maximality, acyclicity and the endpoint decoder.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf Part I §§6–7, formal offsets and forest coding
found: 2026-12-22
---

## Statement

**PROVED** in the manuscript's block regime. **CHECKED** abstract form. Consider $n\ge2$ successive moves in a real space with basis $e_z$ indexed by their labels. At position $i$ move by $t_i e_{z_i}$ from $v_i$ to $v_{i+1}$. Set aside $I$ exceptional positions and partition the rest into $B$ contiguous blocks. Within each block every label occurs in at most one consecutive run, whose total displacement is nonzero. For pairs $i,j$ of nonexceptional occurrences of the same label $z$, form $(e_z,v_i-v_j)$. Suppose at most $r$ such pairs can be chosen with all their vectors jointly independent. Across **all** coefficients and label choices satisfying these bounds the number of equality partitions of the $n$ positions is at most
$$\exp(O(n))\, (2n)^{O((2r+1)B+I)}$$
with absolute constants. In particular this is exponential in $n$ if $((2r+1)B+I)\log(2n)=O(n)$.

## Why it works

Quotient by the span of a maximal independent collection of pairs. Choose a basis from the images of coordinate directions, omitting at most $2r$ labels. For each retained direction every nonexceptional start lies on a single parallel affine line. A difference outside that line would add a pair. Compress runs, then split at omitted runs and block ends. This leaves at most $(2r+1)B$ segments.

Draw the bipartite graph of retained lines and transition points, identifying equal points. A simple cycle would sum nonzero displacements on distinct independent directions to zero. Consecutive lines differ and the two endpoints of an internal run are distinct in the quotient. Thus each segment follows the unique forest path between its endpoint lines. One-run segments use the same endpoint twice.

**CHECKED.** Record boundary and type bits, a parenthesis traversal of an ordered rooted forest on at most $2n$ vertices with type bits, two endpoint numbers per segment, a partition of at most $2rB$ omitted runs and one representative per exceptional position. Traversal numbers remove the need to name the original labels. The decoder is independent of the numerical $t_i$.

## Limits

A zero run permits immediate reversal. A repeated label in many disjoint runs can make the exceptional count large. The source separately proves its block decomposition using forbidden paths. I did not independently check that global count.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Test on trace words of patch operators. Independent formal directions are easy to introduce, but physical returns need to imply low-rank constraints in those directions. Reject if disjoint commuting patch moves form unconstrained rectangles of growing rank.
- ARGUED (2026-12-22) · Untested. For higher Chowla correlations, try encoding the low-rank residue patterns only after the [high-rank alternative](random-divisor-rank.md) has been bounded.
