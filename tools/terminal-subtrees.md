---
name: Disjoint small subtrees carrying many defects
does: Convert a positive density of defective births into many separated tests, apart from an exponentially small ordered-time weight.
use_when: Events occur in a growing genealogy and exceptional changes of parent can contaminate an apparently clean branch.
kind: counting
field: Collision histories
status: proved
checked: CHECKED by Codex by deriving the ordered forest weight and charging both ends of each changed edge.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Boltzmann-Grad-limit-for-stable-radial-potentials-on-regular-kinetic-intervals-September-23-2026/paper.pdf §6.2, selection of terminal subtrees (05-exposure.tex)
found: 2026-12-22
---

## Statement

PROVED, combinatorial part. Use plane binary forests with $h$ roots and $n$ internal vertices. Assign times in $[0,T]$ to internal vertices, increasing from parent to child. Give each shape Lebesgue measure in these times. For integer $M\ge1$ and $s(v)$ the number of internal vertices below and including $v$, the total weight of shapes with at least $b$ vertices satisfying $s(v)>M$ is at most
$$
 2^{2n+h}T^n M^{-b}.
$$
On a remaining forest suppose $a$ candidate internal vertices are marked defective and $r$ internal vertices forbidden. There are at least $\max(0,a-b-Mr)/M$ pairwise disjoint descendant subtrees, each rooted at a candidate, containing at most $M$ internal vertices and avoiding all forbidden vertices. Count an external attachment at the segment it actually targets.

## Why it works

CHECKED. Interleave the two descendant orders at each fork and interleave roots' orders. The count is $n!/\prod_v s(v)$, so the ordered weight is $T^n/\prod_v s(v)$. A preorder internal/leaf word uses $2n+h$ bits. Each forbidden vertex has at most $M$ ancestors with small subtrees, including itself. The remaining candidates are nested or disjoint. Each inclusion-maximal subtree accounts for at most $M$ candidates. Mark both the changed child and the new target before selecting. In a tree with a continuation through the cut, mark that continuation at the attachment.

## Limits

The weight bound needs ordered measure or an explicit comparison with it. The source loses part of the exponent when comparing parent sums. If $r$ is fixed as a fraction of $n$ before $M$ is chosen the deterministic estimate may be empty. Selection is data-dependent and does not certify independence of tests. I did not check the full comparison to microscopic histories.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use yet. A perturbative time-ordered expansion could carry noncommuting defects at internal vertices. First check that integrating scale parameters actually gives the ordered volume. Imposing an arbitrary order on an unordered polymer does not pay the hook factors.
