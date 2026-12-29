---
name: A countable diagonal test for closed-subspace lattices
does: Forces order continuity from a sequential closed-set representation and a countable join-dense family.
use_when: A proposed invariant-subspace lattice has many directed joins and a suspected obstruction to representation.
kind: rigidity
field: Operator theory and domain theory
status: proved
checked: Codex reconstructed the nested approximation, directed-set reduction and the rational-line obstruction. The converse construction was not verified.
source: https://doi.org/10.5281/zenodo.25645965 §12.1, pp. 43–44, Lemma 12.1 and Theorem E
found: 2026-12-27
---

## Statement

**PROVED** Let \(L\) be a complete lattice with \(a\wedge\bigvee D=\bigvee_{d\in D}(a\wedge d)\) for every nonempty directed \(D\). Suppose \(b\mapsto X_b\) embeds its order into closed subspaces of a Banach space, with increasing sequential joins sent to closed unions and decreasing sequential meets to intersections. Then for all rows \(a_{n,k}\) increasing in \(k\),
\[
\bigwedge_n\bigvee_k a_{n,k}
 =\bigvee_{f:\mathbb N\to\mathbb N}\bigwedge_n a_{n,f(n)}.
\]
If some countable \(U\subset L\) generates every element by joins, then \(L\) is continuous. That is, \(b=\bigvee_{a\ll b}a\), where \(a\ll b\) means every nonempty directed family with supremum at least \(b\) contains a member above \(a\).

## Why it works

**CHECKED** Put \(b\) equal to the left side. Start with \(c_0=b,\ x_0\in X_b\). Since \(c_{n-1}\wedge a_{n,k}\uparrow c_{n-1}\), choose \(k=f(n)\) and \(x_n\) in the corresponding smaller space \(X_{c_n}\) within \(2^{-n}\epsilon\) of \(x_{n-1}\). Completeness puts the limit within \(\epsilon\) of \(x_0\) and in every chosen space. Taking the closed space of the right-hand side gives the difficult inclusion.

For each \(u\in U\) below \(b\) but not way below it, choose a directed witness missing the upper cone of \(u\). Enumerate the members of \(U\) lying under some witness member and dominate them successively by an increasing sequence in the witness. Intersect with \(b\) to get a row with join \(b\), still avoiding \(u\). Repeat rows if necessary. Every diagonal meet excludes every bad \(u\), so is a join of elements way below \(b\). The identity finishes the proof. If there are no bad elements the conclusion is immediate.

## Limits

**CHECKED** An order embedding alone is insufficient. For example, open subsets of the rational line have a countable base. No nonempty open \(W\) is way below the entire line. Choose an irrational point inside a real interval whose rational points lie in \(W\). Increasing open complements in the rational line of shrinking closed intervals around that point cover the line without covering \(W\) at any finite stage. Thus these opens cannot be such a complete Banach subspace lattice. They still embed in a coordinate subspace lattice using basis vectors labelled by basic opens.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct gap use. A lattice of subspaces alone contains no scale for the Hamiltonian.
- **ARGUED** Invariant-subspace realization problem (2026-12-27), worked as a necessary test. It cannot exclude the two-element lattice. The long operator construction in the source is a separate claim.
