---
name: Antichain control of recursive polynomial expansion
does: Expand a product to unequal depths while bounding its degree and preserving the variables it ignores.
use_when: Recursive substitutions mix linear and quadratic terms, and ancestor reuse would spoil multilinearity.
kind: multiscale
field: Combinatorial algebra
status: proved
checked: CHECKED by Codex by structural induction and an overlapping-subtree counterexample. The surrounding protocol is outside scope.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000018-pke-from-three-xors/tex/proof/forest.tex#L153-L166 Expansion lemma, also lines 18–44 and 73–94
found: 2026-12-22
---

## Statement

**PROVED** in 000018 with additional class annotations. **CHECKED** specialization. Label the nodes of a rooted forest by indeterminates over a commutative ring. Each internal node is equated to a sum of monomials, each a single child or the product of two distinct children, with scalar coefficients. Start with a monomial supported once on each node of an antichain \(A\). For each \(v\in A\) substitute its descendants to a prescribed depth \(d_v\ge0\), assuming all required expansions exist. Every surviving term is squarefree on an antichain of descendants, with degree between \(|A|\) and \(\sum_{v\in A}2^{d_v}\). The result equals the original modulo the ideal of relations actually expanded. If coefficients are functions of parameters, and every coefficient used and terminal value ignores a common subset of coordinates, so does the value.

## Why it works

At depth zero each factor contributes one variable. A substitution takes one frontier or the union of two frontiers in disjoint child trees. These remain incomparable. Descendants of different starting nodes also have disjoint subtrees even if the depths differ. Multiplication adds the degree bounds and intersects the sets of ignored coordinates. Each individual replacement adds a multiple of its defining relation, with the other factors as multipliers.

## Limits

In a directed acyclic graph sharing a child, replacing both factors by that child yields its square. Allowing a constant term loses the lower bound. The estimate counts factors per term. Both the number of terms and the sum of absolute coefficients can still grow. The source also tracks repeated classes. The node version here requires genuine disjoint subtrees.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** Use only as bookkeeping for nested block expansions. Adjacent blocks sharing a face are the first obstruction. Duplicating a field variable without restoring consistency would change the model.
