---
name: Compressing excursions in endpoint rotations
does: Replace every exterior of a finite graph by finitely many marked permutations and extend a cut certificate through edge additions.
use_when: An endpoint move can reverse a segment without ever inspecting its interior.
kind: local-to-global
field: Hamiltonian path reconfiguration
status: proved
checked: CHECKED by hand here, exact lifting through the first cut and subdivision of added edges.
source: https://arxiv.org/pdf/2612.39888 Appendix A, Remark A.2, Definition A.3, Lemmas A.14 and A.18, §§A.4–A.5
found: 2026-12-26
---

## Statement

**PROVED.** Let \(X\) be a finite simple bipartite graph, \(\rho\in X\), and \(h\) a color. For every ordering \(v_1,\ldots,v_m=\rho\) with \(v_1\) of color \(h\), mark each consecutive pair as an actual edge of \(X\) or a gap. Neighbors may have a gap. For a neighbor \(v_i\) of \(v_1\), \(i\ge2\), reverse the first \(i-1\) vertices, carrying all internal marks, and replace the seam before \(v_i\) by an edge. Exclude \(i=2\) if that seam was an edge.

Suppose from every such ordering with a gap one can reach a move deleting a gap. Then in **any** finite ambient graph inducing \(X\), a Hamiltonian path from a fixed root first meeting \(X\) at \(\rho\), ending freely in \(X\) with color \(h\), and crossing its boundary more than once can reduce its crossing count. Use only moves from the free end to an \(X\)-pivot, deleting the pivot's incident path edge toward the free end. This cut property persists after adding opposite-color edges within \(X\). For balanced \(X\), \(\rho\) opposite \(h\), nonempty connectedness of the rooted path space under these moves persists too.

## Why it works

**PROVED.** Read the path backwards. Every excursion is one gap. Until a gap is cut each exterior string is transported intact, possibly backwards. The first cut deletes exactly one crossing. Subdivide each used added edge once and omit unused additions. The old graph is induced again. Replay until a crossing or an added edge is deleted, repeating when only the latter occurs.

**CHECKED.** Even \(i=2\) is legal at a gap because a nonempty outside string separates the neighbors. Collapsing a subdivided edge preserves every pivot order up to its deletion. When that edge is deleted its old endpoint has color \(h\), so the induction continues with fewer added edges. With no exterior this reaches the original rooted space.

## Limits

**ARGUED.** A direct test has at most \(m!\,2^{m-1}\) states. Connectivity does not bound mixing time. The source's separate computer checks for the specific tiles and conditional Lean assembly were not verified here.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Dropping an excursion's ordered transport loses its holonomy. Two returns along the same endpoints with different group products already test this loss.
- **Periodic boxes (2026-12-26), CHECKED conditional extension.** Restore lateral wrap edges when the lengths are even. A sum over slab boundaries then exposes an empty seam. See [opening periodic seams](opening-periodic-seams.md) for the argument and certificate dependency.
