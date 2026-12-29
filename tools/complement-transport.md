---
name: Transporting complementary designs across adjacent facets
does: Exclude a ten-vertex incidence pattern by following the uniquely determined designs on facet complements.
use_when: Every adjacent pair of facets has overlapping complementary designs with a rigid completion rule.
kind: rigidity
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex — the link-path contradiction, invariant blocks and final incidence count by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-nine-dimensional-counterexample-to-Borsuks-covering-assertion-September-23-2026/paper.pdf §§5–6, six-label systems and edge links
found: 2026-12-27
---

## Statement

PROVED. No pure three-dimensional simplicial complex on ten labels has both properties below.

- Every triangle lies in a positive even number of tetrahedra.
- In the six labels outside each tetrahedron, the induced triangles choose exactly one of each complementary pair of triples, with each pair of labels in exactly two triangles.

For a smooth orthogonality-separating map from $\mathbb{RP}^3$ to the ten-label probability simplex, the [equality theorem](odd-spectral-extension.md) gives the first property. Restriction to the orthogonal complement of a line witnessing a facet uses the six labels. In dimension three the equality theorem gives at least $15\cdot2/3=10$ triangles there. Complementary triples cannot both occur, even in the full induced system, since a line perpendicular to the three witnesses including the original facet would be left without a label.

## Why it works

PROVED. Each vertex link in a six-label system is a five-cycle. Every four labels contain a triangle but never all four. In particular disjoint tetrahedra are impossible. For two vertices, deleting each other from their links leaves two paths with common endpoints and common middle edge. Complementarity forces opposite matchings on their other edges. Thus the links differ on any three remaining labels. Any five labels determine the system by complementation.

Crossing a ridge therefore transports the complementary system by the exchanged transposition. Three facets on a ridge would transport around a triangle to a single forbidden transposition, hence each ridge has exactly two facets. Edge links are cycles. A path $v_0,\ldots,v_4$ of distinct vertices would transport by $(v_0\,v_2),(v_1\,v_3),(v_2\,v_4)$ successively. This identifies the links of $v_4$ and $v_2$ on the three unused labels in the initial complement, impossible. Thus links have length three or four.

CHECKED. At a fixed facet group vertices by their unique replacement across the opposite ridge and include that replacement in each block. A triangular link makes two replacements shared, a square makes the two exchanges commute. Thus all omissions of one vertex per block give facets. Every facet must hit some block twice or be disjoint from one such choice. Four blocks fail this for the initial facet. The $6-t$ labels outside $t$ blocks contain no triangle by purity, hence at most three remain. Therefore there are three blocks of sizes $3,2,2$ and three outsiders. A pair of outsiders has two triangles in the initial complement, so one uses a size-two block. Its only possible completion is the partner, contradicting even incidence.

## Limits

No conclusion for complexes with boundary or if the induced triangles only contain a design with extra triples. I did not formalize the topological input.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Gauge choices need not be discrete or have unique completion.
- Borsuk diameter problem (2026-12-27) · PROVED use. Ten smaller-diameter pieces fail for the rank-one projectors in the nine-dimensional trace-one affine space.
