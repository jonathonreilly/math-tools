---
name: Realizing a cosystolic distance by terminal separation
does: Build a binary chain complex with one protected class and prescribed dual distance from a graph with two terminals.
use_when: Logical representatives can be broken into disjoint packets and their total repetition must be separated from their local degree.
kind: construction
field: Homological quantum codes
status: proved
checked: Codex checked the ranks, shortest path argument and label cancellation at both types of internal vertex.
source: https://arxiv.org/pdf/2612.37575v1 Appendix C, pp. 38–40, Lemmas 15–16, Procedure 6, (C86)–(C117)
found: 2026-12-31
---

## Statement

PROVED. For a finite connected loopless undirected multigraph with distinct terminals $s,t$, use binary vertex-edge incidence $N$. Delete the two terminal rows to make $N_0$. Let the rows of $B$ span $\ker N$ and be cycles, with repetitions allowed. Take as rows of $R$ a basis of $\ker B^\top$. With middle spaces indexed by edges and the chosen cycles, use successive maps
$$\mathbb F_2^{V\setminus\{s,t\}}\xrightarrow{N_0^\top}\mathbb F_2^E
\xrightarrow B\mathbb F_2^{\#\text{cycles chosen}}\xrightarrow R\mathbb F_2^{\#\text{relations}}.$$
The homology dimensions at edges and cycles are one and zero. The minimum weight in $\ker N_0\setminus\mathrm{im}\,B^\top$ is $\mathrm{dist}(s,t)$.

For a series of blocks, each consisting of $k_i\ge1$ internally disjoint parallel paths of length $r_i\ge1$, distance is $\sum_i r_i$. Given binary maps $H_ZH_X^\top=0$, take representatives $l_i\in\ker H_Z$ of the same nonzero class modulo $\mathrm{im}\,H_X^\top$. Split each as a disjoint sum of $k_i$ packets. Label every edge of path $j$ in block $i$ by packet $j$. The resulting edge map $P$ sends the star of $s$ to $l_1$ and gives added incidence count $\sum_i r_i(l_i)_x$ on data coordinate $x$.

## Why it works

CHECKED. The ranks of $N_0,B$ are $|V|-2, |E|-|V|+1$. Completeness of relations gives $\ker R=\mathrm{im}\,B$. A relative cycle outside the cycle span has exactly $s,t$ as odd vertices and contains a path joining them. A shortest path achieves equality. For the labeling, equal packets cancel at subdivision vertices. Transition stars give $l_i+l_{i+1}$, in the check span. Thus $PN_0^\top$ factors through $H_X^\top$ and $H_ZP$ kills every star, so its rows belong to the cycle span.

## Limits

Distance does not bound the weight of a cycle basis, the number of cycles using an edge or the distance of a merged code. The source searches separately for sparse choices. I did not rerun those searches.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. A long charged path can coexist with arbitrarily cheap neutral excitations. A center-distance argument misses that sector.
- Constant-overhead fault tolerance (2026-12-31). ARGUED, open scaling test. Check maximum packet incidence and cycle congestion as distance grows, then the merged distance and quotient overlap separately.
