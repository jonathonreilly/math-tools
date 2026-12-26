---
name: Gluing graph maps with whole-fiber control
does: Join graph maps across paired collars without losing diameter control on disconnected fibers.
use_when: Nullhomotopies can introduce new preimages far from an old fiber.
kind: local-to-global
field: Geometric topology
status: proved
checked: CHECKED by Codex by following a vertex through each stage, including coincident attachment vertices.
source: [Separating interfaces and slab cover](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/build/sections/05-slabs.tex) · [Graph map, anchors and paired collars](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spectral-scalar-curvature-and-Urysohn-width-in-dimension-three-October-5-2026/build/sections/06-graph-gluing.tex)
found: 2026-12-22
---

## Statement

PROVED · Suppose a cut manifold $N$ is reglued by a quotient $q:N\to M$ pairing its boundary components, where $M$ is metric. Take disjoint locally finite compact collars $B\times[0,1]$ of connected boundary components with finite fundamental groups, seam at 0, each paired union of image diameter at most $L$. Suppose $N$ has a locally finite partition of unity with compact supports subordinate to sets $U_v$ with $\mathrm{diam}\,q(U_v)\le D$, at most two functions positive at each point. There is a continuous map of $M$ into a locally finite simplicial graph with all fibers of diameter at most $D+2L$.

## Why it works

Take the graph of simultaneous positivity. At each inner collar end keep the smallest subcomplex containing its image. Every vertex there is positive somewhere on that end, including the endpoints of an edge visited only in its interior. The subgraph is finite and connected. A finite fundamental group maps trivially to a free group, so lift to its covering tree and contract there to a chosen vertex. Use half the collar for this homotopy. For each pair add a private three-edge path between the chosen vertices with two fresh interior vertices, and take both seam copies to its midpoint. Compact support and local finiteness imply finite attachment degree.

At an old image point fix any vertex of its open simplex's closure. All unmodified preimages are in its cover set and every modified preimage lies within $L$ of that set by the collar-end observation. A new image point uses just one pair. The paper obtains $D=440$, $L=2\pi+2$ by finding a common separating interface for each radial slab component, then grouping a locally finite partition by cover member.

## Limits

A nullhomotopy through the full target need not preserve the anchor. Individual interface separation matters for the slab step. If every interface separates, each edge of the complementary-region graph is a bridge and a single interface separates the basepoint from a connected slab beyond the cut.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct use seen. Bounded diameter of a quotient fiber gives no estimate on the conditional weights along that fiber.
