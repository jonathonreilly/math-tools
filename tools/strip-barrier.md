---
name: Finding and sweeping a logical strip
does: Build a nontrivial logical Pauli by single-qubit changes while charging only generators near two moving cuts.
use_when: A two-colouring separates distant strips and each local term incident to a site has bounded multiplicity.
kind: bound
field: Quantum error correction
status: proved
checked: Codex checked the parity argument, periodic strip widths, partial rows and both boundary counts. The general operator formalization was not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bpt-2d-code-tradeoff.html §§3, 5 and 7, BW 2.9–10 and BW 1.15–18
found: 2026-12-28
---

## Statement

**PROVED** in BW 2.10 using a **CITED** path construction. Take finitely many qubits on the integer plane or a square discrete torus of integer side \(L\ge1\), with any finite bound on qubits per site. Let commuting Hermitian Pauli generators \(g_i\) generate a stabilizer excluding \(-I\) and admitting a nontrivial logical Pauli. Assume each support is contained in a translate of an \(r\times r\) site box, cyclically on a torus, and at most \(m\) generators touch each site, \(r,m\ge1\) integral. Then some nontrivial logical Pauli can be built from the identity by steps on at most one qubit, with at most \(6r^2m\) anticommuting generators at each step. For the Hamiltonian \(-\sum_i g_i\) the energy increase is at most \(12r^2m\).

## Why it works

**CHECKED.** Use the binary symplectic representation and the first three rules in [strip cleaning](strip-cleaning.md). Make vertical strips of width \(r\) on the plane. For \(L\ge2r\) use the largest even number of strips that fit at width \(r\), adding the remainder to the last. Every width is less than \(3r\). No box touches two distinct strips of the same parity. If all strips were correctable, even and odd unions would be correctable, leaving no logical vector. Choose a logical supported in one strip.

Sweep its factors in row order, in arbitrary order inside the current row \(t\). A violated generator touches both an applied factor and an unapplied one, since the complete operator commutes. In its cyclic interval of at most \(r\) rows there is an applied site either among the last \(r\) rows ending at \(t\) or among the first \(r\) rows of the sweep if the interval crosses the origin. For a split row use row \(t\) itself. Those two bands in the strip have at most \(6r^2\) sites. Charge violations there. On a torus smaller than \(2r\) count every site instead.

## Limits

Only one logical with one low-cost path is guaranteed. This gives no lifetime estimate and no uniform result when the incident-generator count grows. In dimension three an additional transverse size enters a sweep of a slab.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), failed as a barrier-to-gap inference.** A low-cost path for a winding insertion would give no lower bound on equilibrium weight or mixing. Even the width estimate needs exact local commuting constraints.
- **ARGUED — three-dimensional self-correcting quantum memory (2026-12-28), open direction.** Test whether a logical slab in a proposed model can be cleaned further into a bounded-width tube. A forced membrane blocks that step.
