---
name: Covering a turning support and its opposite chain
does: Reduce a short-loop obstruction in a partition cone to a test on pairs and chains and detect failure of the test by two supports.
use_when: A local geodesic can turn only at a defective lattice pair and certain regions exclude points half a period apart.
kind: local-to-global
field: CAT(0) geometry and braid groups
status: conditional
checked: Codex checked a failure of the particular neighbour cover at eight points, including five Lean lemmas. The radial geometry and the source checks through seven were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/braid-groups-cat0-conjecture.html §§5–7, BX 1.4 and the companion BX 1.3, 1.8, 1.25–27
found: 2026-12-28
---

## Statement

**CITED** induction criterion [BX 1.3](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/braid-groups-cat0-conjecture-background.html#B537ba674). Put \(P_n=\mathrm{NC}(n)\), partitions of cyclically ordered points ordered by refinement. Noncrossing means that alternating endpoints \(a,b,c,d\) with \(a\sim c,\ b\sim d\) must all be in one block. Use rank \(n-\#\mathrm{blocks}\). For \(u\in P_n\) let \(V_u\) consist of vectors over a fixed finite field whose entries sum to zero on every block. Equivalently eliminate the last coordinate by the total-sum equation. Call \(u,v\) defective if at least one of \(V_u+V_v,V_u\cap V_v\) is not represented by a partition in \(P_n\).

For ordered cyclic neighbours \(i,j\), set \(S_{ij}=\{z:\{i\}\text{ is a block or }i\sim_z j\}\). Test every defective pair and every chain \(D\) above the bottom. Require some \(S_{ij}\) to contain both \(D\) and **all** elements comparable with both \(u,v\).

If the cones of all intervals \(a<b\) in \(P_{n-1}\) are geodesic CAT(0) and this test passes, the same holds in \(P_n\). Include the whole lattice among the intervals. The orthoscheme cone assigns a coordinate to each rank step in the interval. A chain weight on \(a<z\le b\) adds that weight to the first \(\mathrm{rk}(z)-\mathrm{rk}(a)\) coordinates. Only the weight of \(b\) may be signed. Glue Euclidean chain cones along common faces with the path metric.

## Why it works

**PROVED** reduction in BX 1.4 using two **CITED** geometric inputs. On the slice transverse to the common diagonal, a forbidden short loop has a turning time whose support consists of elements comparable to a defective pair. Half a period later its support is a chain. A suitable product region cannot contain both supports. The cover test forces precisely this contradiction. Proper intervals handle local curvature away from the tip. For implementing the finite test, intersect masks of allowed ordered neighbours over the two sets. Extending a chain can only delete choices, so maximal chains suffice.

**CHECKED — eight points.** Number them \(0,\ldots,7\). Let \(u\) have just the nonsingleton block \(04\), and \(v\) just \(26\). Their sum of subspaces is spanned by \(e_0-e_4,e_2-e_6\). It lacks \(e_0-e_2\), but any representing noncrossing partition must identify 0 with 2 because the chords cross. Here \(e_a-e_b\in V_z\) iff \(a\sim_z b\).

Choose the common upper bound \(z\) with sole nonsingleton block \(\{0,2,4,6\}\). Take \(D\) to consist of one partition with nonsingletons \(\{1,3\},\{5,7\}\). For every even \(i\), \(z\) rules out both neighbours. For every odd \(i\), the chain rules out both. Thus the test fails over every field.

## Limits

[Lean source](../work/Turning.lean) and [log](../work/Turning.log) check noncrossing, the common upper bound, failure of the neighbour cover, the binary difference-vector test and incompatibility with a noncrossing partition. Identification with the source's block-sum convention and the general-field argument are by hand. This witness disproves the sufficient covering hypothesis only. It need not occur on a loop. The more general product sets of BX 1.4 are not excluded.

## Tried on

- **CHECKED — CAT(0) braid-group conjecture (2026-12-28), failed for this extension to eight.** Any replacement cover must handle these two supports, or prove they cannot be opposite on a short loop.
- **ARGUED — Yang–Mills (2026-12-28), no use identified.** There is no established radial slice or turning-pair constraint for Wilson histories.
