---
name: Shrinking support by cleaned iterated commutators
does: Bound the logical level of a locality-preserving unitary by the number of thickened correctable regions.
use_when: Representatives of a testing group can avoid prescribed regions and their conjugation preserves exact supports.
kind: rigidity
field: Fault-tolerant quantum computation
status: proved
checked: Codex checked support intersection, inverse spread, scalar compression and the induction. The asymptotic family theorem was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bravyi-koenig-protected-gates.html §§4–6, BZ 1.10–11 and BZ 1.2–3
found: 2026-12-28
---

## Statement

**PROVED** in BZ 1.2. On finitely many qubits with an integer pseudometric let \(V\) isometrically encode logical qubits onto a stabilizer code. Every logical Pauli must admit a physical Pauli representative \(Q\) with \(QV=VP\). Partition physical qubits into \(A_0,\ldots,A_D\). Every \(N_R(A_j)\) must be correctable, meaning it supports no Pauli commuting with the stabilizer and acting nontrivially modulo scalar on the code. Let a unitary \(U\) preserve the code and send operators supported in \(B\) under conjugation into \(N_\rho(B)\) for every \(B\), with \(2^D\rho\le R\).

Then \(V^*UV\in L_D\) for any sequence of unitary classes with scalars in \(L_0\) and
\[
 [P^{-1}WPW^{-1}\in L_m\ \text{for every logical Pauli }P]\ \Longrightarrow\ W\in L_{m+1}.
\]
At dimension two the usual choice gives a Clifford gate.

## Why it works

**CHECKED.** The inverse of a spreading unitary has the same radius. Its conjugate of a local operator commutes with the full operator algebra outside the enlarged set, by conjugating the latter forward. A unitary \(K\) of radius \(s\) supported in \(A\) gives
\[
 \mathrm{supp}(Q^\dagger K Q K^\dagger)\subseteq A\cap N_s(\mathrm{supp}\,Q)
\]
by the two bracketings. Conjugating by a product Pauli preserves support. The commutator spreads by at most \(2s\).

At step \(j<D\) clean each Pauli representative off \(N_R(A_j)\) by [symplectic cleaning](strip-cleaning.md). The commutator misses \(A_j\) and all previously removed classes. After \(D\) steps it is supported in the last class. Compression there is scalar by expansion in local Paulis. Anticommuting terms compress to zero and all commuting terms compress to scalars. Unwind the implication. For the Clifford conclusion, scalar commutators with every Pauli characterize Paulis up to phase by the simultaneous Pauli conjugation eigenbasis.

## Limits

A depth \(t\) circuit of disjoint gates per layer with diameter at most \(w\) gives \(\rho=tw\). Exact cleaning, exact support and a code-preserving action are essential. Approximate versions need accumulated errors as well as a stable substitute for the hierarchy implication.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), failed for direct substitution.** Imaginary-time evolution is not unitary. Even a local plaquette trace is a nontrivial gauge-invariant test, so the entire gauge-invariant subspace is not a locally correctable code.
- **PROVED — Bravyi–König hierarchy bound (2026-12-28), worked.** [Shifted cuts](shifted-cut-colours.md) produce the required neighbourhoods once every bounded separated piece is below code distance and no stabilizer generator joins two pieces.
