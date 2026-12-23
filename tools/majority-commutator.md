---
name: Majority of commuting involutions localizes a commutator
does: Implement a common symmetry while confining each local commutator to the tied spectral subspace.
use_when: An odd number of commuting implementations act identically on one algebra but differ on local observables.
kind: algebraic
field: Operator theory and quantum information
status: proved
checked: Codex checked the joint spectral decomposition and the odd-product intertwiner. The application to lattice symmetries is a separate test.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000111-even-mansour-grover-optimal/even-mansour-grover-optimal.pdf §7, Lemma 7.3, p. 13
found: 2026-12-22
---

## Statement

**PROVED** (single-family case of Lemma 7.3, stated in operator notation). Let $S_1,\ldots,S_{2s+1}$ be commuting self-adjoint unitaries, $s\ge1$. Let
$$
 M=\operatorname{sgn}\sum_i S_i,\qquad
 Q_j=1_{\{0\}}\left(\sum_{i\ne j}S_i\right).
$$
Then $M$ is a self-adjoint unitary fixing every common fixed vector. For any bounded $A_j$ commuting with every $S_i$ except possibly $S_j$,
$$
 [M,A_j]=[S_j,A_j]Q_j,\qquad
 \|[M,A_j]f\|\le2\|A_j\|\,\|Q_j f\|.
$$
If all $S_i$ conjugate an operator $B$ to the same $B'$, then $MBM=B'$ and every $Q_j$ commutes with $B$.

## Why it works

**CHECKED**. On the joint sign space of all indices except $j$, a nonzero sum has magnitude at least two. There $M$ is scalar. On a tie it equals $S_j$. The spectral blocks are invariant under $A_j$. For the last claim expand majority in Walsh monomials on the sign cube. Only odd products occur, and each exchanges $B,B'$. The tie indicator has only even products. This avoids the loss of unitarity that an arithmetic average can suffer.

## Limits

**CHECKED**. Commutation is needed for joint signs. The estimate is small on a particular vector only if its tie mass is small. Pairwise equal single-sign biases do not determine the probability of a tie. If all implementations coincide, the construction returns the original involution.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, failed for parallel center sheets acting on gauge-invariant states. Multiplying the links crossing either of two parallel cuts by the central sign differs by the vertex gauge transformation equal to that sign between the cuts. Thus the two actions agree on physical states and majority adds nothing. For replica exchanges on distinct slabs, first test commutation with the transfer weight at a slab boundary and measure tie mass on a neutral excitation.
- Quantum spin systems (2026-12-22) — **ARGUED**, untested as a logical symmetry with many disjoint representatives. Check the norm on a low-energy vector and whether local errors commute with every other representative.
