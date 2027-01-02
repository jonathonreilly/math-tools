---
name: Anticommutation rank from syndrome cancellation
does: Lower-bound stabilizer nullity from the local mixing error of an exact eigenstate.
use_when: Pauli terms are sparse in the anticommutation graph and a putative eigenstate has nearly featureless local marginals.
kind: bound
field: Quantum many-body theory
status: proved
checked: CHECKED by hand, both binary rank estimates and the Gram bound
source: https://arxiv.org/pdf/2612.35684v1 Theorems 1–2, Appendix A and supplement pp. 11–12 of PDF
found: 2026-12-26
---

## Statement

PROVED ([Theorems 1–2](https://arxiv.org/pdf/2612.35684v1#page=2)). Let \(H\) be a sum of \(M\ge1\) distinct nonidentity Pauli strings of weight at most two on \(N\) qubits with nonzero real coefficients. Let \(\psi\) be any normalized eigenvector, \(\nu=N-\log_2|\{P:P\psi=\psi\}|\) counting signed Pauli strings. Let \(\epsilon\) be the maximum trace distance (half trace norm) of any marginal on at most four sites to normalized identity. Then \(\epsilon\ge 2^{-\nu-1}\). If each term anticommutes with at least one and at most \(\Delta\) others,
\[
 \nu\ge M/(2\Delta)-(M+1)2\epsilon/(1+2\epsilon).
\]

## Why it works

CHECKED by hand. Group terms of \(H-EI\) with nonzero coefficients by commutation signs against the stabilizer. Different sign lists give orthogonal vectors, so each group cancels separately. Pairwise overlaps in a group have modulus at most \(x=\min(1,2\epsilon)\) by marginal duality. The largest coefficient requires group size \(t\ge1+1/x\) (zero is impossible). Its Gram matrix has rank at least \(t/(1+(t-1)x^2)\ge1/x\), in a joint eigenspace of dimension \(2^\nu\).

Over \(\mathbb F_2\) the Pauli labels use the alternating commutator pairing. Their span modulo the stabilizer's orthogonal space has dimension at most the group count \(\Gamma\le(M+1)x/(1+x)\). On that orthogonal space the pairing has rank \(2\nu\). Adding one direction adds at most two to rank. Conversely basis rows of the anticommutation matrix must cover all columns, hence rank at least \(M/\Delta\).

## Limits

Exact cancellation is essential. A commuting term gives a zero column. I did not check the generic nonintegrability results. The nullity measures preparation cost under a particular operations model, not an energy.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Wilson link spaces lack a bounded Pauli presentation uniform in the cutoff. The target controls low energies rather than maximally mixed small marginals.
