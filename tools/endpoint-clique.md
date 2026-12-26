---
name: Prescribed path lengths across any vertex cut
does: Convert pair expansion and a clique exclusion into simple paths of every length up to twice the minimum degree parameter minus two across a cut.
use_when: A tree supplies a fixed return length only when path ends lie in distinct branches.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED by Codex on the endpoint rotations, the first vertex of the final clique and the tight order case.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cycle-clique-Ramsey-numbers-September-25-2026/Cycle-clique-Ramsey-numbers-September-25-2026.pdf §3, paths of a prescribed length and closure through the breadth-first tree
found: 2026-12-26
---

## Statement

**PROVED.** Let \(s\ge4\) be an integer. Let \(H\) be a finite simple connected nonbipartite graph with no \(K_s\), minimum degree at least \(s\), and \(|N_H[\{v,w\}]|\ge2s\) for each nonadjacent pair, using the closed neighbourhood. For every nontrivial bipartition of its vertex set and integer \(1\le l\le2s-2\), there is a simple path with \(l\) edges whose endpoints are on different sides.

## Why it works

A pair \(y,z\) on opposite sides shares a neighbour \(x\), since all vertices communicate by even walks. Delete \(y,z\), and work in the component \(K\) containing \(x\). A path of order \(l\) from any common neighbour suffices by prefixing the appropriate one of \(y,z\). If none exists, take the vertex set \(W\) of a longest path from \(x\). Then \(s-1\le |W|\le l-1\), since \(\delta(K)\ge s-2\).

Let \(E\) be all possible ends of paths from \(x\) on exactly \(W\). All neighbours of such ends lie in \(W\cup\{y,z\}\), too small for a nonadjacent pair. Thus \(E\) is a clique. Rotating the end around any neighbour puts that neighbour's successor in \(E\). This gives \(s-2\le |E|\le s-1\) and makes \(E\) a final consecutive block on every such path.

**CHECKED.** Let \(u\) precede that block and \(w_0\) start it. Reorder the block to finish at any \(w\ne w_0\). No neighbour of \(w\) in \(K\) can precede \(u\), by the successor rule. When \(|E|=s-2\), the degree bound forces all these \(w\) to see \(u,y,z\). When \(|E|=s-1\), if only \(w_0\) saw \(u\), the other ends would all see both \(y,z\), while \(d_K(w_0)\le |E|\) forces it to see one of them. This creates a forbidden clique. With two entrances one can reorder to end at \(w_0\) as well. Thus \(E\) attaches to the rest of \(K\) only via \(u\). Some \(w\in E\) sees both \(y,z\), since otherwise in the larger case every member must see \(u\), also a forbidden clique.

The component \(K\) cannot be complete. The only candidate order \(s-1\) would force every vertex to see \(y,z\). Pair expansion now gives \(|K|\ge2s-2\). The remainder \(K-E\) is connected, and a longest path \(R\) in it starting at \(u\) has order at least \(s-1\) by the degree of its other end \(v\). The tight sum \(|E|+|R|=2s-3\) would confine the closed neighbourhood of the nonadjacent \(v,w\) to \(2s-1\) vertices. Hence traverse \(E\) from \(w\) to another neighbour of \(u\) and continue along \(R\). The first \(l\) vertices suffice.

## Limits

Connected bipartite graphs can fail for every even length with the natural partition. Walks with repeated vertices cannot replace paths. The clique exclusion is used at the attachment step. I did not test optimality of the length range.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Even periodic hypercubic lattices fail nonbipartiteness. The parity obstruction is immediate, and finding a path gives no amplitude bound.
- **PROVED — cycle versus clique Ramsey problem.** In a breadth-first layer, partition the branches under their common ancestor at height \(p\ge2\) above it. If \(1\le k+1-2p\le2s-2\), the path at that length and the tree return produce exactly \(C_{k+1}\). **ARGUED** for longer ranges of cycle versus clique Ramsey goodness, test whether the layer still supplies pair expansion.
