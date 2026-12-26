---
name: Random Schur pivots for a forest volume
does: Turn a local leaf integral into an exact determinant expectation and a deterministic positivity test at support endpoints.
use_when: Eliminating a leaf subtracts a random scalar at its parent and stops at a nonpositive diagonal.
kind: local-to-global
field: Convex analysis on Hermitian matrices
status: conditional
checked: Codex checked the induction and the endpoint equivalence by hand.
source: https://doi.org/10.5281/zenodo.25652294 paper/main.tex, Single edges and leaves (B), lines 365–401, and Forests, cut vertices and remaining cycles (J), lines 1928–1995
found: 2026-12-26
---

## Statement

PROVED under a leaf law. Consider finite Hermitian matrices \(D\) whose nonzero off-diagonal pairs form a forest. Fix \(r>0\) and a functional \(V\) with \(V(\varnothing)=1\), vanishing if any diagonal is nonpositive. Assume an isolated diagonal \(a\) contributes the factor \(r(a)_+\). For any leaf of diagonal \(b>0\) and edge \(q\) to vertex \(x\), write \(D'\) for its deletion and suppose
\[
V(D)=rb\,\mathbb E V(D'-|q|^2 Z_e E_{xx}/b),
\]
where \(Z_e\in[0,1]\) has a law fixed by that edge, unchanged by diagonal updates. For \(n\) vertices, draw all these variables independently and let \(D_Z\) have unchanged diagonals and paired edge entries multiplied by \(\sqrt{Z_e}\). Then
\[
 V(D)= r^n\,\mathbb E[\det(D_Z)\mathbf 1_{\{D_Z\succ0\}}],
 \qquad V(D)>0\ \Longleftrightarrow\ D_m\succ0,\quad
 m_e=\operatorname{ess\,inf} Z_e.
\]
The paper derives its leaf law using (A1)–(A4).

## Why it works

CHECKED. Choose one root per tree. In postorder set \(b_i=D_{ii}-\sum_{j\text{ child of }i}|D_{ij}|^2 Z_{ij}/b_j\). Stop and return zero at a nonpositive pivot. Otherwise return the product of the pivots. A Schur complement at a leaf preserves the remaining positivity test and multiplies its determinant by the pivot. Repeated conditioning therefore implements the assumed law. Lowering any edge cost preserves positive pivots and increases or preserves those above it. Conversely positivity at \(m\) persists on a product of neighborhoods of positive probability, even with no atoms at the endpoints.

## Limits

Taking the positive part of the determinant is wrong. Two disjoint matrices with diagonals one and off-diagonal entries two give a positive determinant and each has a negative direction. Independence is an integration device, with no assertion about the original variables. Cycles generate new edges under elimination and need additional identities. I did not verify the arithmetic assumptions yielding the leaf law.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for literal pruning. The periodic lattice has no leaves. Even after choosing a spanning tree, eliminating a vertex coupled along a plaquette leaves an interaction between its other neighbors. Any exact extension must retain the cycle holonomy.
