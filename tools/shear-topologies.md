---
name: Encoding lower sets by continuous shears
does: Prescribe exactly which blocks can become discrete in an invariant Hausdorff group topology.
use_when: Discrete flags must propagate downward along a finite partial order.
kind: rigidity
field: Topological groups
status: proved
checked: Assistant checked the shear direction and finite-section compactness argument
source: https://arxiv.org/pdf/2612.37031 Lemma 3.3 and proof of Thm 1.1 pp. 5–8
found: 2026-12-29
---

## Statement

PROVED. For a finite poset \(J\) give each block \(W_i\) a countably infinite algebraic basis over \(\mathbb F_2\). On \(V=\bigoplus_i W_i\) require invariance under every block automorphism and all shears \(v_j\mapsto v_j+T v_i\) for \(i<j\), with \(T\) any linear map. The Hausdorff group topologies are precisely products discrete on a lower set \(I\) and with the finite-codimension subgroup base on its complement. Inclusion corresponds to inclusion of \(I\).

## Why it works

CHECKED. Split a block into two isomorphic infinite halves. Off-diagonal maps are shears minus identity and diagonal maps factor through the opposite half. This gives all block endomorphisms and projections continuously. In particular linear functionals are continuous. If finitely many translates of some neighborhood \(U\) cannot cover a block, choose each next vector outside the sum of the previous finite span and \(U\). The map sending basis vectors to this sequence pulls \(U\) back to zero, proving discreteness.

PROVED. Otherwise choose \(4U\subset O\) for a given neighborhood \(O\), and cover by \(m\) translates. Large initial finite sections containing the translation vectors meet \(U\) in density \(\alpha\ge1/m\). With normalized Fourier transform of this indicator, kill all characters with squared coefficient at least \(\alpha^3/2\). There are at most \(2m^2\) by Parseval. On the common kernel the fourth convolution is at least \(\alpha^4-\alpha^4/2>0\), putting that kernel in \(O\). Stabilize intersections on each finite section diagonally. The resulting subspace still has codimension at most \(2m^2\) since an excess would have finite witnesses. Finally an isomorphism shear into a discrete block forces its source discrete.

## Limits

ARGUED. Countability and finitely many blocks enter the two different compactness and product steps. To realize the whole Hausdorff order take a free left-orderable group mapping onto the shear group and apply the forced-open construction. I did not reprove the external existence input for that additional step.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no use identified. Endomorphism invariance of a Boolean sum is much stronger than local gauge invariance.
