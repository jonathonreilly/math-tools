---
name: Affiliation on a common commutant-generated domain
does: Turns two weak exchange identities into closed field extensions affiliated with every neighborhood algebra at once.
use_when: One has a dense word domain and local bounded approximations but no invariant domain for the commutants.
kind: local-to-global
field: Operator algebras and quantum field theory
status: proved
checked: CHECKED by Codex by testing zero sums and using products of commutant elements on a smaller neighborhood. Physical exchange in the manuscript not independently checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scale-and-conformal-symmetry-in-four-dimensional-operational-quantum-field-theory-September-26-2026/main.pdf §8, extension by commutant actions and affiliation
found: 2026-12-28
---

## Statement

PROVED. Fix a localization set \(K\) and an isotone family of von Neumann algebras \(\mathcal M(O)\) over its open neighborhoods, directed downwards under inclusion. Let \(A,A^\sharp\) act on a common dense linear domain \(\mathcal D\) in a complex Hilbert space. Suppose for each \(C\in\mathcal M(O)'\) and \(\phi,\psi\in\mathcal D\),
\[
 \langle\phi,CA\psi\rangle=\langle A^\sharp\phi,C\psi\rangle
\]
and the same with \(A,A^\sharp\) interchanged. There exist closed extensions of the pair, each contained in the adjoint of the other and affiliated with every \(\mathcal M(O)\). When \(A=A^\sharp\) the common extension is symmetric.

## Why it works

Enlarge the domain to the span of \(C_1\cdots C_m\psi\), including empty products and allowing different neighborhoods. Every finite collection of coefficients belongs to the commutant of one smaller neighborhood by isotony. Prescribe \(\widetilde A\sum C_i\psi_i=\sum C_iA\psi_i\) with products absorbed in \(C_i\). CHECKED. Pairing a proposed image of a zero sum with \(\phi\in\mathcal D\) gives zero by exchange. Do the same for the reverse prescription. Applying exchange to \(D_j^*C_i\) for two such sums proves the two adjoint inclusions, hence closability. The enlarged graphs are invariant under every commutant unitary and its inverse, and closure retains this property. This gives simultaneous affiliation.

## Limits

Commuting weakly with spacelike fields alone gives no exchange with the full bounded commutant without additional input. Symmetry does not imply self-adjointness. This construction does not create the initial mixed products, prove cyclicity or identify a previously fixed larger extension.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, open for the full-field construction. Apply to a renormalized local field on the proposed common word domain in the same phase used for the gap. For each neighborhood try bounded local approximants converging on that domain for both the field and adjoint. Such convergence immediately gives exchange. Reject if one has only vacuum-vector convergence or separate scalar sectors.
