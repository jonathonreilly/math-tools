---
name: A forest of bypasses across a separating band
does: Preserve information about two escaping directions even when exterior paths can bypass the central compact set.
use_when: Attaching planes project to monotone lines of bounded pairwise overlap in a tree with height.
kind: local-to-global
field: Three-manifold covers
status: proved
checked: Codex checked the cancellation constant, fixed vertex transfer and common-edge exclusion.
source: [A local obstruction to hyperbolizing abelian covers of surface bundles](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.44/abelian-covers.pdf) · §2 Lemma 2.1, §3 Lemma 3.1 pp. 3–4, and end of §4
found: 2026-12-29
---

## Statement

PROVED. In a unit simplicial tree $T$ with integer vertex heights $b$ changing by one per edge, let distinct lines run monotonically from height $-\infty$ to $+\infty$ and share at most $a$ edges pairwise. For integer $t>a+2$ collapse each high component $\{b\ge t\}$ and each low component $\{b\le-t\}$ separately. Form a bipartite graph on those components with one edge for each line joining its two tails. This graph is a forest. A reduced path of $k$ edges has endpoints at distance at least $k(2t-2a)$ in the collapsed tree. For a group preserving the heights and lines, a subgroup preserving one forest component and fixing a point in the collapsed tree fixes a vertex of that component.

## Why it works

CHECKED. The middle of each line maps to a length-$2t$ segment retaining its original open edges. At each joint remove the maximal backtrack of length at most $a$. The two deletions never exhaust a segment, so no new junction forms. The surviving path in the tree is geodesic. This excludes cycles, including parallel edges. A bounded image orbit is therefore bounded in the forest component. The centre of a bounded subtree gives a fixed vertex or edge, and the two height colours exclude inversion. If several such subgroups share an element fixing no edge, their fixed vertices in the same component must coincide.

PROVED use. Label components outside the compact band by this forest, assigning each exterior branch its attaching edge's component. Escaping marked graphs meeting the same connected horoball then preserve one component. A shared peripheral element cannot fix an exterior edge, so escape in the opposite direction forces arbitrarily long fixed segments.

## Limits

A common component is essential. The paper gets bounded overlap via relative height in nonfibered blocks (CITED), with the adjacent block nonfibered or having only the shared cusp. I did not verify those inputs or the pleated-surface completion.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Long shared segments and cycles of intersecting surfaces on a periodic lattice defeat the tree argument without a new projection.
