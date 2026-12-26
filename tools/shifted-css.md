---
name: Logical Hadamard by translating dual checks and restoring the boundary
does: Turn a single exchange of X and Z followed by type-preserving deformations into parallel logical Hadamards with a computable binary correction.
use_when: Bulk stabilizer tiles agree after translation but opposite boundary types prevent a transversal gate from closing on the original patch.
kind: construction
field: Quantum error correction
status: conditional
checked: Codex checked the block constraint by hand and the binary pairing of the four-qubit images in (B4) in Lean 4.37.1. No physical reliability check.
source: https://arxiv.org/pdf/2612.40645#page=3 Fig. 1, pp. 2–4 and Appendices B–C, pp. 7–9
found: 2026-12-26
---

## Statement

**PROVED** logical algebra, **ARGUED** general physical implementation. Take a CSS stabilizer patch encoding \(k\) qubits with pure \(X\) and pure \(Z\) logical bases paired by anticommutation. Suppose the bulk check supports of opposite types match up to translation and that after a transversal Hadamard a qubit permutation restores the bulk convention. Require a logical Clifford isomorphism back to the original patch using type-preserving CSS deformations and permutations, retaining measurement signs in a Pauli frame. Then the whole operation is \(H^{\otimes k}\) followed by a reversible binary linear circuit up to that frame and global phase.

For the tile construction the offset lies in \((\tfrac12\mathbb Z)^2\). With displaced anchors the paper swaps data left and then down onto the original lattice convention. To exchange the boundary types extend the patch to the right with zero states, wrap the boundary around the lower corner in stages, measure out the old half in the \(X\) basis and translate back. Track the string endpoints by their shifted excitation patterns (the string correspondence is CITED).

## Why it works

**CHECKED.** Write the image of \(X_i\) as a product of \(Z\)'s with row \(B_i\), and that of \(Z_i\) as \(X\)'s with row \(C_i\). Only one step exchanges types, so there are no same-type blocks. Anticommutation gives \(BC^T=I\), hence \(C=B^{-T}\). Eliminate \(B\) by binary row swaps and additions and undo these operations with SWAP and CNOT. In (B4) the \(B\) rows are 1001, 1000, 0100, 1011 and the \(C\) rows 0011, 1001, 0100, 0010. Their pairwise binary inner products give the identity.

## Limits

Bulk translation alone does not verify a finite patch deformation, preserve code distance, or determine the Pauli frame. Appendix D tests two code families under simulated noise. No threshold or microscopic schedule was independently verified.

## Tried on

- Yang–Mills (2026-12-26) — No direct use. Reversible binary logical relabeling says nothing about relative sector weights in a continuous gauge theory. ARGUED, failed as a transfer estimate.
