---
name: Backward weights for a tracial contradiction
does: Turn an approximate orthogonality derivation into a dimension-free lower bound for forbidden probability.
use_when: Measurements are positive partitions of unity and the forbidden products nearly vanish.
kind: computation-to-proof
field: Quantum nonlocality
status: proved
checked: CHECKED the six local inequalities and the weighted Cauchy bound by hand.
source: https://doi.org/10.5281/zenodo.25651249 §2 Lemma 2.1 and §5 pp. 8–10, Lemma 5.1 and (12)
found: 2026-12-26
---

## Statement

PROVED. Let \(\tau\) be a tracial state on a unital \(C^*\)-algebra and \(P_i\) positive contractions grouped into triples summing to \(I\). Put \(\|X\|_2^2=\tau(X^*X)\), \(O_{ij}=\|P_iP_j\|_2=O_{ji}, D_{ij}=\|P_i(I-P_j)\|_2,\ Z_i=\|P_i\|_2\). For any triple \(Q\) use
\[
 D_{ij}\le\sum_{h\in Q\setminus\{j\}}O_{ih}\ (j\in Q),\quad
 D_{ik}\le D_{ij}+D_{jk},\quad O_{ik}\le D_{ij}+O_{jk},
\]
\[
 Z_i\le\sum_{h\in Q}O_{ih},\quad O_{ij}\le\min(Z_i,Z_j),\quad 1\le\sum_{h\in Q}Z_h .
\]
If an acyclic derivation bounds one by a sum of forbidden \(O_e\), let \(c_e\) be their multiplicities after expanding shared subproofs. For distinct leaves \(e=(i,j)\) and weights \(w_e>0\),
\[
 \sum_e w_e\tau(P_iP_j)\ge 1/\sum_e(c_e^2/w_e).
\]

## Why it works

CHECKED. Insert \(I-P_j+P_j\) after \(P_i\). Multiplication on either side by an effect or complement contracts tracial \(L^2\). Completeness gives the other sums. Conjugate \(P_i^2\le P_i\) by \(P_j\), cycle the trace and apply \(P_j^2\le P_j\) to get \(O_e^2\le\tau(P_iP_j)\). Pass a unit coefficient backwards through the graph, adding at common parents. Weighted Cauchy–Schwarz finishes.

## Limits

Use a single branch of the minimum at each inference. Combine duplicate leaf weights correctly. No projectivity is needed. A vector state need not be tracial, and the cost can grow rapidly with derivation depth. The paper's specific game certificate and reported abstract Lean axioms were not replayed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested. For finite transfer truncations try to force a positive probability of a defect from competing partitions. First check cyclicity for the actual functional. A Gibbs-weighted trace generally fails unless the relevant operators commute with its density. A lower bound on a forbidden event is not by itself an upper bound on the box cost.
- Perfect versus maximally entangled nonlocal games (2026-12-26). ARGUED. Search for smaller question sets admitting a low squared-multiplicity certificate. Reject rule systems whose closure never reaches the unit.
