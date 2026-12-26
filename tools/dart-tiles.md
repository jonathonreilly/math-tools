---
name: Tile transport by group labels and oriented edges
does: Specify a binary check support across cells of unequal vertex degree without a global lattice translation.
use_when: One local motif is repeated on a quotient tiling but a grid coordinate alone cannot resolve its orientation.
kind: construction
field: Quantum error correction
status: tested-only
checked: Codex checked the address inversion and binary edge cancellation, without a distance computation
source: https://arxiv.org/pdf/2612.40289v1 Appendix B.1 pp. 9–10 equations (B1)–(B4) and Appendix C pp. 12–15
found: 2026-12-26
---

## Statement

PROVED · Construction rule. On a finite oriented closed quadrilateral tessellation as in Appendix A, let base cells be labelled by the finite symmetry group \(G\) with right action. Each has an \(L\times L\) subdivision and local coordinates \(0\le i,j\le L\). Fix a starting representative \([m,i,j]\), a consistent choice at shared positions, and a reference dart (oriented edge) at each target. For vertex checks choose an outgoing dart, for face checks put the face on its left. Assume check type is determined by coordinate parity. A target \([m',i',j']\) of the same parity has address
\[
 w=m^{-1}m',\quad u=(\Delta j+\Delta i)/2,\quad v=(\Delta j-\Delta i)/2 .
\]
For a finite binary list of such addresses and words \(W\) in outgoing counterclockwise rotation \(r\) and reversal \(l\), evaluate each target as \([mw,i+u-v,j+u+v]\). Apply its word rightmost first to the reference dart, forget orientation and sum in \(\mathbb F_2\) on undirected edges. The result is the support. Require consistency of the placement under quotient identifications.

## Why it works

CHECKED · Equal parity makes both half-sums integral. Subtraction and addition recover the displacement. A full star at a degree-\(q\) vertex uses \(1+r+\cdots+r^{q-1}\); for an oriented \(q\)-gon replace \(r\) by \(r^{-1}l\), following the left face. Opposite darts cancel on projection. Keeping group transport separate from these noncommuting moves avoids a spurious global coordinate frame.

## Limits

ARGUED · The code improvements are computational tests. Check \(H_X H_Z^T=0\) after projection. The rule guarantees neither commutation nor distance. I did not reproduce the searches, QEDist results or module-erasure table. Erasure recovery depends on which logical supports fit inside the erased modules, beyond the minimum weight.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. An oriented walk may enumerate lattice observables, but forgetting orientation and cancelling modulo two loses ordered SU(2) factors. Failed for noncommutative amplitudes.
