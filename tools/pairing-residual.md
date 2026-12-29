---
name: Bounding an invariant residual by matching contractions
does: Replaces the sum of absolute Pauli coefficients by the norm of their projections onto rotation invariants.
use_when: Large residual coefficients cancel after contraction, and the state has exact simultaneous rotation symmetry.
kind: computation-to-proof
field: Quantum spin systems
status: proved
checked: Codex verified the projection algebra, purity factor and small-support recovery by hand.
source: https://doi.org/10.5281/zenodo.25647056 §4, Lemma 10, p. 15.
found: 2026-12-26
---

## Statement

PROVED. Let a density matrix on \(n\ge2\) even spin-1/2 sites be invariant under simultaneous spin rotations. Let \(R=\sum_w R_w w\) be real in the Pauli word basis, each word supported on all \(n\) sites and using each of \(X,Y,Z\) evenly. For a perfect matching \(P\), let \(r_P\) sum coefficients of words constant on each matched pair. Let \(G_{PP'}=3^{c(P,P')}\) where \(c\) counts components of the union (a repeated edge counts once), and \(\lambda\) its smallest positive eigenvalue. Then
\[
 |\langle R\rangle|\le 2^{n/2}\|r\|_2/\sqrt\lambda .
\]
For \(n\le6\) also use \(\sum_P |r_P|\).

## Why it works

CITED invariant theory gives the span of the pairing indicators as the full invariant subspace of this even tensor power. Indeed inversion acts trivially, so proper rotations suffice for orthogonal invariance. CHECKED. With indicator columns \(D\), \(D^TD=G\) and \(r=D^T R\). The squared projected norm is \(r^TG^+r\). The full-support correlation tensor is invariant and has squared norm at most \(2^n\operatorname{tr}\rho^2\le2^n\) by Pauli orthogonality. For at most three pairs, assigning a different letter to each pair isolates its coefficient in the invariant expansion, bounded by one.

## Limits

Null eigenvalues must be removed. Do this separately per support. The constants grow with support. I did not check the paper's large matrix certificates or full list of eigenvalues.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, worked for four bounded adjoint vectors in a common SU(2) frame. See [the sharp classical version](adjoint-pairings.md). At two legs averaging \(R\) gives \((\operatorname{tr}R)I/3\), also sharp on aligned unit vectors. The U(1) adjoint gives no such projection gain. ARGUED, open as the support grows. Reject if the total cost after projection still grows with the number of retained modes.
- Néel order at intermediate anisotropy (2026-12-26) — ARGUED, open. Apply the full rotational estimate only to an invariant auxiliary state.
