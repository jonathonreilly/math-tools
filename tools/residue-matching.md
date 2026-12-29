---
name: Completing a basis match by one extra Gram vector
does: Turn one-sided congruences into a bijection for two families orthonormal at a specialization.
use_when: You have a spanning family and a leading monomial for every vector but no count of the monomials.
kind: rigidity
field: Quantum groups
status: proved
checked: CHECKED by Codex via finite Gram minors, including the infinite-index case
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/canonical-crystal-bases.html §6, Proposition QJ 3.25, steps 1–6
found: 2026-12-28
---

## Statement

PROVED for the canonical and PBW bases of the positive half in finite type, with finite index set and a reduced expression of the longest Weyl element. CHECKED transferable form. Let \(R\) be a local domain with maximal ideal \(\mathfrak m\), fraction field \(K\), and \(V\) a \(K\)-space with a symmetric bilinear form. Let \(B,P\) be indexed families, each with Gram entries in \(R\) and Gram matrix equal to the identity modulo \(\mathfrak m\). Suppose \(B\) spans \(V\) over \(K\), algebraically. For each \(b\in B\) suppose
\[
 b-p(b)\in\mathfrak m\,\mathrm{span}_R P
 \quad\text{for some }p(b)\in P .
\]
The assignment is unique and bijective, even for infinite families. In the source \(R=\mathbb Q[q]_{(q)}\), and the stronger error in \(q\mathbb Z[q]P\) is supplied by a separate CITED lemma.

## Why it works

CHECKED. Pairing against \(p\) recovers the indicator of \(p=p(b)\) in the residue field. Pairing against a second \(b'\) therefore recovers the indicator of \(p(b)=p(b')\), forcing injectivity. Adjoin any missed \(p\) to \(B\). Every finite principal Gram determinant is 1 modulo the ideal and hence nonzero in \(K\). This contradicts the finite expansion of \(p\) in \(B\). A rank count for infinite index sets would miss this obstruction.

## Limits

One must prove the leading congruences. Orthogonality alone allows rotations. Replacing algebraic span by topological density can lose the finite dependence used at the end. No uniform condition number near the specialization follows. The grand loop and geometric positivity inputs were not checked.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, failed as a trace bound. Even an exact match of two spin-network bases allows a transfer operator proportional to the identity on arbitrarily many matched states. Test multiplicities before drawing spectral conclusions.
- Comparison of canonical and cluster bases (2026-12-28), ARGUED, untested. Check both residue Gram matrices and a single leading term in each weight. A mixed leading term defeats this test.
