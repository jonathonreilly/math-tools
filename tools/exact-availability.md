---
name: Matching exact support patterns by disjoint copies
does: Count elements present on precisely a prescribed family of smaller supports.
use_when: Equal total cardinalities do not give a bijection compatible with all restrictions.
kind: construction
field: Symmetric extensions of set theory
status: proved
checked: CHECKED by Codex by separating collisions and forbidden occurrences and tracing the generic density argument. The monoid and support-descent theorems are inputs here.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Partition-Principle-does-not-imply-Choice-September-24-2026/partition-principle-without-choice.pdf §2, probe property, §3, support descent and §4, exact fibers (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Partition-Principle-does-not-imply-Choice-September-24-2026/build/sections/quotients.tex#L118-L248)
found: 2026-12-28
---

## Statement

PROVED mechanism, in set form. In an ambient universe with choice suppose each support $D$ in a family closed under the intersections used below has a local set $B(D)$ included in a common $B(R)$, monotonically in $D$, with
$$B(D)\cap B(E)=B(D\cap E).$$
Assume $|B(R)|\le\mu$ for an infinite cardinal $\mu$. Fix a root $P$, tests $D_i\subseteq R$ and a desired subset $U$ of test indices. Suppose there are $\mu$ supports $M_j\subseteq R$ containing $P$ with pairwise intersection $P$, each with some $b_j\in B(M_j)\setminus B(P)$. Require $M_j\subseteq D_i$ for $i\in U$ and $M_j\cap D_i=P$ for $i\notin U$. Then exactly $\mu$ elements of $B(R)$ have availability set $\{i:b\in B(D_i)\}=U$. It suffices to have intersection descent for the displayed pairs.

## Why it works

CHECKED. Equality between two copies descends to $P$. Availability in one forbidden test also descends to $P$. Both contradict the choice of the copy. Conversely every required test contains the copy. If a second family satisfies the same conditions for every possible pattern in either family, match each exact fiber separately to preserve all these tests simultaneously.

PROVED application. For names of equivalence classes, work in an ordinary extension with choice. The supported root names have a wellorderable range by least code. A nonwellorderable quotient therefore supplies a class outside this range. Translate a supporting diagram with its condition to the prescribed copies. To ensure $\mu$ active copies for uncountable $\mu$, split the ground family into $\mu$ disjoint groups of size $\mu$. Below the shared root condition, any countable partial condition misses the nonroot support of a copy in each given group. Extension to activate one is dense. Genericity hits each ground dense set. The extra root beyond the tested diagrams permits the required intersections.

## Limits

No claim of a single equivariant matching over different ambient supports follows from the cardinal count. The paper needs further identifications and a selector. A probe can extend the root without extending the entire base of tests. In that case use the supported name in the ambient diagram, not an undefined local quotient.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Separate boundary descriptions need not intersect in the algebra of the shared boundary, and equal cardinalities give no control of Gibbs weights.
