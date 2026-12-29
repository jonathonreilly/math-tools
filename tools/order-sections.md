---
name: Counting invariant orders through simple sections
does: Decides invariant orderability in finite rational rank and separates finitely many orders from continuum many.
use_when: A symmetry group must preserve an additive total order and repeated constituents may or may not split.
kind: algebraic
field: Ordered groups and skew braces
status: proved
checked: CHECKED by Codex the split-section test, the finite count and the distinction from repeated factors. Hölder and Jordan–Hölder are CITED.
source: https://arxiv.org/pdf/2612.41355 §6, pp. 20–22, Lemmas 6.1–6.2 and Theorem 6.3
found: 2026-12-26
---

## Statement

PROVED. Let a group \(\Lambda\) act by automorphisms on a torsion-free abelian group \(H\) of finite rank. Form \(V=\mathbb Q\otimes H\). For each simple composition factor \(X\) of \(V\) over \(\mathbb Q[\Lambda]\), take \(R_X\) to be the image algebra on \(X\). Let \(\Sigma(X)\) consist of unital embeddings \(R_X\to\mathbb R\) sending every group element's image to a positive real.

There is a translation- and \(\Lambda\)-invariant total order precisely when every \(\Sigma(X)\) is nonempty. In that case there are continuum many orders if a subquotient \(T/S\) of submodules is \(X\oplus X\) for some simple \(X\). Otherwise there are exactly
\[
 c(V)\prod_i (2|\Sigma(X_i)|)
\]
where \(c(V)\) counts actual composition series and factors are counted with multiplicity. For a brace with additive group \(H\), take the action \(b\mapsto -a+(a\circ b)\) for each \(a\). This gives orders left-invariant for both laws.

## Why it works

PROVED. Clear denominators to extend the order uniquely to \(V\). Convex subgroups there are rational subspaces, and the finite chain is fixed level by level. Each jump embeds additively in the reals by Hölder's theorem. Uniqueness up to positive scaling forces the action to be by positive scalars. Hence its image algebra embeds in the reals and is a number field, and the jump is a direct sum of copies of its simple module. Conversely order simple factors by signed embeddings and compare lexicographically, looking at the highest nonzero quotient first.

CHECKED. On \(X^2\simeq K^2\), the maps \((x,y)\mapsto\psi(x)+t\psi(y)\) for \(t\notin\psi(K)\) are injective and distinct slopes are separated by rational comparisons. Extend through the other levels. Without such a section every jump is simple. Every quotient has multiplicity-free socle, so only finitely many choices of first simple submodule occur at each step. The convex series recovers these choices and the induced signed embeddings, preventing overcount.

## Limits

A multiplicity count alone can fail. A single two-dimensional unipotent Jordan block has two identical factors but only one invariant line and no split double section. It gives four orders. This rational argument needs an abelian underlying group.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. The compact link group has torsion, and even a putative invariant order of linearized data supplies no quantitative decay estimate.
