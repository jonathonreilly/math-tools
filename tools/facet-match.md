---
name: Encoding a complex by two labelled matching ideals
does: Realize the face poset as the intersection of two isomorphic principal ideals.
use_when: Comparisons of multisets use injections, and colours can change without changing a coarse invariant.
kind: construction
field: Poset topology and knot concordance
status: proved
checked: Codex checked both matching directions, repeated labels and the simplex case.
source: [Intervals in the ribbon concordance order](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.54/ribbon-intervals.pdf) · §5, pp. 10–11, proof of Theorem 1.2, with §6 Lemma 6.3
found: 2026-12-29
---

## Statement

PROVED construction, extracted from the graph-knot realization. Let $L$ be a finite simplicial complex on a nonempty vertex set $V$, facets $\mathcal M$. Order finite multisets of $(i,S)$, $i\in\{0,1,2\}$ and $\emptyset\ne S\subseteq V$, by injective matching to equal colours and containing sets. Put
$$P=\{(0,V)\}\uplus\{(1,F):F\in\mathcal M\},\qquad Q=\{(2,V)\}\uplus\{(0,F):F\in\mathcal M\}.$$
Their principal ideals are isomorphic. The intersection, including the empty multiset, is exactly the face poset of $L$. Deleting its bottom and taking the order complex gives the barycentric subdivision.

## Why it works

CHECKED. The permutation $0\mapsto2\mapsto1\mapsto0$ identifies the ideals. Only colour zero survives both tests. The first matching gives capacity one, the second requires containment in a facet. This works even for one facet equal to $V$. Dropping injectivity would allow several small faces at once.

PROVED implementation in §5. Encode vertices by inverse pairs of distinct $(2,p)$ torus knots for odd primes $p$, sets by sums and colours by two successive winding-two cables with signs $++,+-,-+$. The signs are recoverable on a nonempty output yet invisible to the Seifert matrix. A final common $(2,1)$ cable makes the endpoints prime. The matching rule uses Theorem 1.3.

## Limits

The abstract identity needs exact matching order. Extra comparisons in another realization may enlarge the intersection. I did not verify the graph-knot classification. For suspension in §6 one also has to lift whole chains and prove both covering complexes contractible.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. There is no injective deletion order on the two Wilson measures.
