---
name: Affine span of disjoint subtree covers
does: Recover the entire affine hull of exact subtree covers from just the required node equations.
use_when: Subtrees may overlap away from the prescribed nodes and one needs to rule out hidden affine constraints.
kind: local-to-global
field: Chordal graphs
status: proved
checked: Codex checked the leaf induction and the necessity of avoiding an unrequired node in the extension step.
source: https://github.com/EliotCassidy/Maths/blob/fe8c7b9eac40ecb07ff904ee09d1aaf987ad9595/box-perfect-graphs/recognition/recognition.pdf §4, Theorem 4.4, Lemma 4.5 and Theorem 4.6, pp. 13–14
found: 2026-12-28
---

## Statement

**PROVED.** Let $\mathcal F$ be a finite indexed family of nonempty subtrees of a finite tree $T$, repetitions allowed. Write $S(x)$ for the indices containing node $x$. Require $I\subset V(T)$ (possibly all nodes) with $S(x)$ nonempty and inclusion-maximal among all $S(y)$ for each $x\in I$. Every member occurs in a pairwise disjoint subfamily covering $I$. Incidence vectors of all such subfamilies affinely span precisely
$$
 \{z\in\mathbb R^{\mathcal F}:\sum_{j\in S(x)}z_j=1 \ (x\in I)\}.
$$

## Why it works

**CHECKED.** Induct simultaneously for all families on a smaller tree. An unrequired $p$ can be avoided if no required $S(x)$ is contained in $S(p)$, by adding the singleton $\{p\}$, requiring $p$, using occurrence and removing the singleton.

Delete leaf $\ell$ with neighbour $p$, removing the singleton indices $Z$ there and trimming the other subtrees. Disjointness survives in both directions because every other member through the leaf contains $p$. Write $S_0=S(\ell)\setminus Z$. With $Z$ empty, transfer a required leaf to $p$ since maximality forces equal rows. With $Z$ nonempty, drop the leaf requirement. Some reduced cover avoids $S_0$. Otherwise occurrence for each member through $p$ forces $S(p)=S_0$, and all covers meet $p$. Either $p$ was required or the avoidance observation gives a required row contained in $S(p)$. Both contradict maximality against $S(\ell)$.

If required, lift reduced coordinates by putting $1-z(S_0)$ on one singleton. The avoiding cover supplies differences between all singleton choices. If optional, lift by zero and the avoiding cover supplies every singleton unit direction. This proves both assertions, starting with the simplex or unrestricted span on one node.

## Limits

**CHECKED.** If $S(x)\subsetneq S(y)$ and $x$ is required, a member of the difference can never appear. The covers must be disjoint on the whole tree. **CITED** the paper also gives a derivation using very strongly perfect graphs.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No immediate use. A tree of overlapping supports would have to respect periodic winding constraints.
- Chordal box-perfection (2026-12-28) · **PROVED** take subtrees of maximal cliques containing each vertex. A minimally non-unimodular submatrix then belongs to a full face description. A leaf of the selected clique hull supplies a unit column to exhibit unequal maximal minors.
