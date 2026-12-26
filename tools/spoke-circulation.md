---
name: Cycle reversal and coherent leading coefficients
does: Use two groupings of a signed sum to force an acyclic matching with a disjoint partner.
use_when: A bad cycle can be reversed at fixed weight but the full unperturbed sum may vanish.
kind: construction
field: Planar graph theory
status: proved
checked: Author of this entry checked the disk equations, phase change and lowest-degree coefficient by hand.
source: §§2–3 states and existence https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Paired-states-and-Hamiltonian-cycles-in-cubic-bipartite-planar-graphs-September-24-2026/build/paper.tex#L208-L246 | §§4–5 disk identity and cancellation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Paired-states-and-Hamiltonian-cycles-in-cubic-bipartite-planar-graphs-September-24-2026/build/paper.tex#L347-L589 | §6 extraction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Paired-states-and-Hamiltonian-cycles-in-cubic-bipartite-planar-graphs-September-24-2026/build/paper.tex#L616-L718
found: 2026-12-22
---

## Statement

**PROVED.** Let \(T\) be a finite connected simple sphere triangulation on at least four vertices with opposite face colors across each edge. Choose an outer black face. A state matches each other black triangle bijectively to an incident nonouter vertex, using every such vertex once. A pair \((r,s)\) is ordered and disagrees on every triangle. If any pair exists, some pair has the edges opposite \(s(t)\) forming a forest. There is a pair if the triangulation has no separating triangle.

## Why it works

**PROVED.** For a directed edge let \(\delta=1\) if black is left and \(-1\) otherwise. Choose one outgoing side from each matched vertex in its matched triangle. In a simple directed cycle of length \(h\), let \(I\) count interior vertices, \(B,W\) interior black and white faces and \(l\) cycle sides black inside. Then
\[
B+W=2I+h-2,\quad3(B-W)=2l-h,\quad B=I+l.
\]
The last equality uses the bijection, since exactly \(l\) boundary tails match inward. **CHECKED.** Substitution gives \(3(2l-h+2)=2l-h\), so counterclockwise circulation is \(-3\), clockwise \(+3\).

Sum \(i^J\exp(x\sum_t a(t,s(t)))\) over pairs, \(J=\sum_t\delta(r(t),s(t))/3\). At fixed \(s\), orient each opposite edge from \(r(t)\) to the third corner. A cycle selected using \(s\) alone is directed by the outdegree constraint. Reverse it by shifting \(r\) to the other endpoints. **CHECKED.** The change on a triangle in the numerator is twice the old opposite-edge sign, hence \(\Delta J=\pm2\). The exponential stays fixed. Cyclic terms cancel.

**PROVED.** Now group by the unoriented edges joining the two states. Every component is a cycle with two free orientations. Draw spokes from black centers to corners. Give each bounded spoke face circulation one by sending a unit along a dual path to infinity in its component. Use center-to-corner weights \(a\). Detouring each cycle edge through its center preserves simplicity and orientation since only one side per black triangle is used. Thus the two head-weight sums satisfy \(L_+>L_-\) with \(+\) counterclockwise. The factor is \(-i(e^{xL_+}-e^{xL_-})\). Minimum-cycle groups all have the same leading phase and strictly positive magnitudes. The sum cannot vanish identically.

## Limits

**PROVED.** To obtain two induced trees, the three rooted components become one spoke tree upon adding the outer center. Root its complementary dual tree across the prescribed outer edge. Assign each deleted spoke to its child white face to select one edge there and add the prescribed edge. A cycle before that addition would give \(B-W=2l-h\), contradicting the disk identities. The complementary dual cycle separates the two induced trees. Separating triangles are handled by gluing with matching cap prescriptions.

**ARGUED.** Positivity uses a plane and a disk. Coherent minimum degree proves existence only. I did not verify the external Pfaffian-graph application.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Failed for a direct orientation bias. For \(U\in SU(2)\), the fundamental character takes identical values on \(U\) and \(U^{-1}\) by the two reciprocal eigenvalues. The two weights then have zero difference. A usable variant would need a different insertion and a treatment of winding cycles without disks.
