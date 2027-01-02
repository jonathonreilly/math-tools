---
name: A singlet obstruction to averaging paired gauge links
does: Bound the total mass removed by five Haar projections on two independent physical replicas and rule out an improvement of a trace test.
use_when: A proposed compression pairs gauge links by common rotations but the two replicas are separately gauge invariant at each vertex.
kind: bound
field: Harmonic analysis on lattice gauge fields
status: conditional
checked: CHECKED by hand using Peter–Weyl and Schur orthogonality, with finite and scalar implications checked in Lean
source: Derived here for the matching comparison inspired by https://arxiv.org/pdf/2612.35684v1 Appendix B p. 7 and https://arxiv.org/pdf/2612.35727v1 Eq. A4 p. 12
found: 2026-12-26
---

## Statement

CHECKED by hand. The papers motivate the construction. This obstruction is a deduction here.

Let a finite oriented graph have no loops and no two distinct edges with the same ordered endpoints. Equip each link with \(SU(2)\) Haar probability. A physical function is invariant under \(u_e\mapsto g_{s(e)}u_e g_{t(e)}^{-1}\) for independent vertex rotations \(g_v\). Arrange links arbitrarily in five rows with equally many columns, padding with variables on which physical functions are constant.

In each column and for \(r\in\mathbb Z/5\), pair rows by \(i\leftrightarrow2r-i\) leaving \(r\) alone. Give each pair and singleton its own independent Haar left and right rotations, common to its members **and** to both copies of the graph. Let \(P_r\) denote the rotation average on the two copies. For an antisymmetric vector \(v\) physical separately in both copies,
\[
 \sum_{r=0}^4\|P_r v\|^2\le \tfrac58\|v\|^2 .
\]
Let \(K\ge0\) be Hilbert–Schmidt with range in the physical subspace, \(A=\wedge^2 K,\ C_r=(I-P_r)A(I-P_r),\ b_r\ge\|C_r\|\). Then
\[
 B=\sum_r b_r^2\operatorname{Tr} C_r^2
 \ \ge\ \tfrac52\,\|A\|^2\operatorname{Tr} A^2 .
\]
Thus the [five-average test](matching-frame.md) \(187625 B\le128(\operatorname{Tr}K^4)^2\) implies the simpler \(3002\|A\|^2\operatorname{Tr} A^2\le(\operatorname{Tr}K^4)^2\). On these graphs one can discard the five-average test if the aim is to improve that sufficient condition.

## Why it works

**First resolve the two copies separately.** CITED Peter–Weyl gives a spin label for each edge in each copy and one representation space at each end of that edge, dual at one end. Fix all these labels. The projectors onto these blocks commute with the gauge actions and all \(P_r\). Swapping copies can interchange blocks. Antisymmetry is used here only to remove the all-trivial block, consisting of constants.

Pick an edge with at least one nonzero spin. At either end its pair of representation spaces has the action of two independent copies of the vertex group. The reduced density on this pair for a normalized vector in the block commutes with that product group. By irreducibility it is the normalized identity. Under the diagonal \(SU(2)\), the trivial representation occurs only for equal spins, with multiplicity one. Its probability is then \(1/(2j+1)^2\le1/4\) because \(j>0\). The probability of a trivial diagonal label at **either** end is at most \(1/2\). This estimate is taken before conditioning on the diagonal labels.

**Now resolve the diagonal spins at all ends.** These finer projectors commute with the diagonal vertex action and each \(P_r\). For a nonzero projection the singleton row must have trivial diagonal labels, and the two ends of each type in a row pair must have equal diagonal spin, separately for left and right. A nonzero label anywhere permits at most one \(r\). Indeed two compatible reflections generate a transitive action on five rows in that column, forcing the singleton zero throughout. In the sector where all diagonal labels vanish, the independent link average fixes the sector and also kills every antisymmetric function by the simultaneous swap in [the matching proof](matching-frame.md). Hence this sector is absent. Equivalently, apply the full independent average before resolving the individual spins. It commutes with the first decomposition too.

In sectors with both end labels nontrivial on the chosen edge, a compatible reflection must pair it with another edge. At least one type of end is paired across **different** vertices by the ordered-endpoint hypothesis. In a normalized fine sector the reduced density on those two diagonal spin spaces commutes with rotations at these distinct vertices independently. It is again normalized identity. The required rank-one singlet therefore has probability at most \(1/4\). This uses only diagonal gauge invariance, which survives the finer resolution. All other projection constraints can only decrease the probability.

For sectors with a trivial end on the chosen edge use the bound one. Their weight \(w\le1/2\) gives \(w+(1-w)/4\le5/8\). Summing orthogonal blocks proves the first assertion.

**Turn the loss into a comparison.** If \(A=0\) the claim is immediate. Otherwise choose a top unit eigenvector \(v_*\) and an orthonormal family \(v_i\) for the positive eigenvalues \(\lambda_i\). All are physical on both copies. Write \(p_r=\|P_r v_*\|^2,\ q_{ir}=\|P_r v_i\|^2\). Reversing factors identifies the nonzero spectrum of \(C_r\) with that of \(A^{1/2}(I-P_r)A^{1/2}\). Its top Rayleigh quotient and squared diagonal entries give
\[
 b_r\ge\|A\|(1-p_r),\qquad
 \operatorname{Tr} C_r^2\ge\sum_i\lambda_i^2(1-q_{ir})^2 .
\]
Use \((1-p)^2(1-q)^2=1-2p-2q+2pq+(p+q-pq)^2\). For each \(i\) the sum over the five rows is at least \(5-2(5/8)-2(5/8)=5/2\). This proves the comparison without any estimate on the eigenvalue distribution.

## Limits

The argument uses two separately physical copies at the first step, then only diagonal invariance. It fails for loop variables based at a single vertex, for paired parallel links with identical ordered endpoints, or for arbitrary vectors in the ambient space. It rules out a gain for this particular sum of norm and second-trace bounds. It leaves open estimates directly on fourth traces.

CHECKED [Obstruction.lean](../work/2026-12-23/b05/Obstruction.lean) verifies the finite propagation of labels, scalar sector weighting, product inequality, five-term sum and final implication. Kernel log gives the axioms. The representation theory, operator argument and the physical interpretation have only hand checks.

## Tried on

- **Wilson links (2026-12-26) — CHECKED, failed as an improvement.** The periodic transverse graph with all sides at least four has the required distinct endpoints. Once the positive transfer operator has range in the gauge-invariant subspace, the obstruction applies to every arrangement of its links, independent of coupling. This rejection concerns a proof strategy, with no implication against a spectral gap.
- **Gauge fixing (2026-12-26) — CHECKED by a separate test.** Quotient by a spanning tree first. The remaining loop holonomies transform by one simultaneous conjugation. The distinct-vertex step disappears. A [forced Haar marginal](haar-witness.md) still prevents improvement for Wilson weights at sufficiently weak coupling under the stated trace identities.
