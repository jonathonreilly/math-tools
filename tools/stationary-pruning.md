---
name: Weighted pruning of tree embeddings
does: Extracts many disjoint extensions with controlled loss in an irregular bipartite graph.
use_when: The degrees vary too widely for counting restrictions by cardinality.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex — checked normalization, deletion charges and internal hitting-set cost
source: https://hexagonmath.org/2612.08336v1 §2, tree measure and robust subfamily lemma
found: 2026-12-26
---

## Statement

PROVED. In a finite simple bipartite graph with \(E>0\) edges and positive degree floors \(a,b\) on sides \(M,N\), let \(d=\min(a,b)\), \(\rho(v)\) be the corresponding floor divided by degree. For a labelled side-assigned tree \(T\) with \(h\ge2\) edges weight each side-preserving map respecting adjacency by
\[
 Z_T=E\, b^{|T_M|-1}a^{|T_N|-1},\qquad
 w_T(\phi)=\prod_{v\in V(T)}[\rho(\phi(v))]^{\deg_T(v)-1}.
\]
Here \(T_M,T_N\) are the two vertex classes and \(Z_T\) is the total weight before requiring injectivity. Take integer \(\eta\ge2\) with \(2h^2<\eta^{2h-3}\). In a family of injective copies group by images of labelled leaves. Every present class must weigh at least \(\eta^{h^2}\). On splitting at any internal vertex, restore it to each piece with its incident edge. For each piece of \(s\) edges require every leaf class of distinct restrictions to weigh less than \(\eta^{s^2}\) using that piece’s weight.

Delete weight at most \(2c_T\eta Z_T/d\), where \(c_T\) counts nested nonempty connected subtrees differing by one vertex. Each surviving leaf vector has \(\eta\) copies disjoint off the leaves. For every such nested pair, each surviving smaller restriction has at least \(\eta\) different surviving extensions to the larger.

## Why it works

CHECKED. A degree-biased root followed by uniform independent neighbor choices gives \(w_T/Z_T\) on all homomorphisms, independently of root. Each failed extension costs at most \(\eta/d\) times the mass of its smaller restriction. Delete all copies of that restriction once. Drop classes below half threshold, charging their remaining weight to prior removals in the same class.

If disjointness fails, a maximal packing gives fewer than \(\eta h\) internal vertices meeting every copy. Pin a nonleaf at one of them. The weight is bounded by the product of piece weights since the missing factor is \(\rho^{\deg-1}\le1\). The sum of squared piece sizes is at most \((h-1)^2+1\), giving total at most \(h^2\eta^{1+(h-1)^2+1}<\eta^{h^2}/2\).

## Limits

ARGUED. The deletion budget can empty the family. The split hypothesis needs its own argument. I did not check all subsequent path and spider embeddings.

## Tried on

- Rational exponent problem for bipartite extremal numbers (2026-12-26) — ARGUED, untested. Try unequal subdivision lengths. Stop if one short split is already heavy.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. Conditioning on a subtree need not leave a uniform neighbor law in a plaquette ensemble.
