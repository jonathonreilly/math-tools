---
name: A clique bound against a Gram trace witness
does: Converts incompatible projection overlaps into a nonseparable Choi matrix of a composition of two PPT maps.
use_when: Commutation is guaranteed only on the support of a low-rank Gram matrix.
kind: counterexample
field: Combinatorics and operator theory
status: proved
checked: CHECKED by Codex for block symmetry, the Gram lower bound and support obstruction. The large combinatorial realization was not enumerated.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entanglement-with-zero-distillable-secret-key-in-local-dimension-ten-September-27-2026/paper.pdf §§9–10, rectangular projection criterion and fiber amplification
found: 2026-12-28
---

## Statement

PROVED. Take \(Q\) real unit vectors \(u_q\in\mathbb R^K\) and set \(c_{qr}=u_q^Tu_r\). For each \(q\) take a partition of identity in \(\mathbb C^D\) by mutually orthogonal projections \((P_i)_{i\in I_q}\), with disjoint finite index sets of total size \(n\). Require \(P_i,P_j\) to commute when \(i\in I_q,j\in I_r,c_{qr}\ne0\). If any set of indices with \(\operatorname{tr}P_iP_j>0\) for every distinct pair has size at most \(\kappa<Q/K\), then
\[
 \Psi(E_{ij})=c_{qr}P_iP_j
\]
and its Hilbert–Schmidt adjoint are completely positive and remain so after output transpose. The Choi matrix \(C=\sum E_{ij}\otimes\Psi^\dagger\Psi(E_{ij})\) has trace \(Q^2D\) and is nonseparable.

## Why it works

The Choi blocks of \(\Psi\) are Gram blocks of \(v\mapsto u_q\otimes P_iv\). They are symmetric under exchange of block indices, proving positivity after partial transpose as well. The diagonal of \(C\) at \((i,j)\) is \(\operatorname{tr}P_iP_j\). Its compression \(B\) to \((i,i)\) has entries \(c_{qr}^2\operatorname{tr}P_iP_j\). Thus \(\operatorname{tr}B=QD\) while the entry sum is \(D\sum c_{qr}^2\ge DQ^2/K\) by the rank bound.

A positive sum of product projectors must respect every diagonal zero term by term. Each compressed product vector \((x_i y_i)_i\) is supported on a clique because its two distinct nonzero coordinates also force the crossed diagonal \((i,j)\) positive. Cauchy–Schwarz bounds its squared coordinate sum by \(\kappa\) times its squared norm, a contradiction after summing.

## Limits

The inequality is strict. Requiring commutation for every pair can preclude the desired incompatibility. The alternative realization uses restricted intersections and tensors. If every subset of a vector list of size \(b\) avoiding an orthogonal pair has size at most \(\delta b\), a subset of the \(t\)-fold tensor list avoiding \(2^t\) pairwise orthogonal vectors has size at most \(t\delta b^t\). Indeed the first coordinates with fibers larger than the inductive bound cannot contain an orthogonal pair. This amplifies the finite parity obstruction at substantial dimension cost.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. For strictly positive overlap tables the clique can contain every label. Exact forbidden pairs would have to survive coarse graining.
- Low-dimensional counterexamples to PPT composition bounds — ARGUED, untested. Optimize the ratio \(Q/K\) against the overlap clique number first.
