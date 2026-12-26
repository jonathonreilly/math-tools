---
name: Opening periodic seams by endpoint rotations
does: Extend Hamiltonian path reconfiguration from open stacks to rings of slabs by exposing an unused seam and sliding a deletion around one cycle.
use_when: A path endpoint can eliminate an excursion from a slab and every opening of the ring has connected path space.
kind: local-to-global
field: Hamiltonian path reconfiguration
status: conditional
checked: CHECKED here by hand conditional on the source slab and box inputs. Lean checked abstract descent, gluing reachability and the cyclic list move.
source: https://arxiv.org/pdf/2612.39888 pp. 2–4, Theorem 1.1, Lemma 2.3, p. 7 Lemma 3.6 and Appendix A, Lemmas A.14 and A.16. Periodic extension local to this entry.
found: 2026-12-26
---

## Statement

**CHECKED by hand, conditional extension.** Use finite simple graphs and **unoriented** spanning simple paths. An endpoint may add an edge to a nonconsecutive vertex and delete the path edge at that pivot on the side of the moving endpoint. The pivot may be the opposite endpoint. Paths related by a sequence of these backbites are called connected.

Partition the vertices into at least two nonempty induced slabs around a ring. Every edge between slabs belongs to one seam between successive slabs. For two slabs use two disjoint seam sets. Each slab touches only its two distinct incident seams. Assume the following.

1. For any spanning path and any endpoint in a slab with more than one path edge leaving it, there is a sequence moving that end with pivots in the slab, staying internal up to and including the addition in the first move that deletes a boundary edge.
2. After deleting all graph edges of any one seam, the spanning paths in the remaining graph are connected.
3. Some spanning cycle uses precisely one edge of each seam.

Then all spanning paths in the ring are connected. For (3) one may instead connect any two seam choices by a sequence of pairs, each sharing such a cycle for those two seams alone.

**CHECKED application conditional on cited inputs.** Take three factors of even lengths at least six, each a path or a cycle. All spanning paths of their Cartesian product are connected by backbites. This includes the fully periodic box. One length may even be four if the other two are even and at least six, by the separate argument below. The source flags periodic boundaries on p. 2 as outside its result. This deduction is mine. I make no priority claim.

## Why it works

**CHECKED.** Count the used edges in **all seams together**. If both seams incident to a slab containing an endpoint are used, apply (1) and stop at the first boundary deletion. All added edges have both ends in that slab. Thus the count decreases by one. Repeat with the slab of a current endpoint. At termination some seam is unused. The sequence need not keep the endpoint in the original slab.

All paths avoiding one seam belong to one component by (2). Delete the chosen seam edge of the cycle in (3). This produces a path avoiding that seam. From the path \(x,\ldots,y\), add the closing edge \(xy\) from \(x\) and delete the edge into \(y\) from its predecessor. Up to reversal the new path is \(y,x,\ldots\). This rotates the missing edge by one position. Moving around the cycle connects the components for all choices of seam.

**CITED graph inputs.** In [the box paper](https://arxiv.org/pdf/2612.39888#page=4), Lemma 2.3 gives the following for an ordinary two-layer slab over a rectangle of sides at least six. It has the endpoint cut property (1) in an arbitrary ambient graph inducing the slab, its spanning paths rooted at any fixed vertex are nonempty and connected by moves of the other end, and every opposite-color vertex is attainable as that other end. Appendix A uses computer certificates in Lemma A.16. By A.14, adding opposite-color edges preserves the cut and rooted properties. The old paths still realize every opposite-color endpoint. See [excursion compression](excursion-gaps.md) for the subdivision argument.

**CHECKED, three-dimensional deduction.** Induct on the number of cyclic factors. With none, use the paper's Theorem 1.1. Pick one cycle direction of length \(2k\) and bundle its layers into \(k\) successive pairs. Each induced pair is a two-layer slab over the other two factors. All wrap edges in that base join opposite colors since each periodic length is even. Restoring them by A.14 gives (1). Opening a seam leaves exactly a product with one fewer periodic direction, giving (2). In the base rectangle take a path visiting the rows in alternating directions, omitting any wrap edges. Copy it in each layer, reversing every other copy. Consecutive copies join vertically at their common end coordinate and even parity closes the last to the first. This cycle crosses every layer interface once, giving (3).

**CHECKED, length four.** Split into two two-layer slabs. Their cut properties reduce any path with two or more crossing edges to one crossing, counting both end interfaces together if periodic. At a fixed crossing all such paths are connected by rooted connectivity in each slab. To switch between two crossings whose endpoints in the first slab have opposite colors, select a spanning path between the two attachment points in each slab. This is possible since their counterparts also have opposite colors. The two paths and two crossings form a cycle. Slide its missing edge from one crossing to the other. Crossings of the same color on the first side can be joined through any crossing of the other color, available on a full interface. This argument also works for two abstract slabs with the stated endpoint properties, a consistent two-coloring and both colors represented at the contacts.

## Limits

**CITED, unresolved verification.** I did not rerun the eleven tile computations or the authors' conditional formalization. The ordinary box and slab inputs share that dependency. The local file `work/Seams.lean` checks reachability assuming descent and the opening and bridge hypotheses, and independently checks the path-list reversal implementing one or many cyclic slides. The graph realization of the hypotheses, including color and geometry, is a hand argument. This does not certify the entire periodic theorem in Lean.

**CHECKED.** A wrap along an odd length can connect vertices of the same checkerboard color. A seam count for just one preferred opening can increase if the decomposition is changed mid-proof. Keep the partition fixed during descent. Connectivity says nothing about mixing time and does not assert connectivity of ordered paths under a convention forbidding reversal.

## Tried on

- **Periodic backbiting (2026-12-26), CHECKED conditional result.** The even boxes stated above satisfy the cut-and-cycle reduction subject to Lemma 2.3, A.14 and the open theorem. For a new lattice, first try to find the once-per-seam cycle. A bridge in the graph kills this sufficient construction.
- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Opening a periodic seam in a path uses an exact zero of its edge count. A Wilson integral assigns positive weight to links on every seam. Removing a seam would require a quantitative bound on its effect on the trace.
