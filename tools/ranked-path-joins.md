---
name: Acyclic selection from overlapping lists of path joins
does: Choose one edge per list while keeping the union of the original paths and joins a linear forest.
use_when: Endpoint congestion is fractionally below one but a matching can still close cycles.
kind: construction
field: Graph decomposition
status: proved
checked: Codex checked the rank obstruction, load normalization and repair sum
source: https://arxiv.org/pdf/2612.40224v1 Theorem 4.1 p. 24 and §6 pp. 40–44
found: 2026-12-26
---

## Statement

PROVED · Fix \(0<\alpha<1\) and \(b\) sufficiently large depending on \(\alpha\). Let \(\mathcal P\) be finitely many vertex-disjoint paths of positive length. Take pairwise disjoint lists \(L_1,\ldots,L_s\) of unordered pairs of ends from **different** paths. Write \(d_j(v)\) for the number of pairs of list \(j\) at end \(v\). Assume
\[
 (\log b)^{200}\le |L_j|\le b^2,\quad d_j(v)\le2,\quad
 \sum_j d_j(v)\le b^2,\quad
 \sum_j d_j(v)/|L_j|\le1-\alpha .
\]
There is one pair from each list whose addition gives vertex-disjoint paths.

## Why it works

Reserve whole paths. Keep the large sets of primary pairs on the other paths and spare pairs entirely on the reserve. Make triples (list, end, end). Weight primary triples for label \(j\) by \(\mu/a_j\), with \(a_j\) the primary count. Each label has degree \(\mu\). If \(a_j\ge(1-\alpha/3)|L_j|\), each end has weighted degree at most \(\mu(1-\alpha)/(1-\alpha/3)\).

Orient and rank the paths randomly. Permit joins only from a terminal end to an initial end one rank higher. A near-perfect matching is built by random rounds, equalizing survival probabilities with private deletion trials. Control the missed labels separately for each reserved path and dyadic list size. A local lemma then selects spare pairs on mutually distinct paths.

CHECKED · A cycle in the matching would have one incoming and one outgoing join per path, contradicting strict rank increase. With \(h=(\log b)^2\), at most \(2m/h\) missed labels per size contribute at most \(3200/(\alpha^2m)\) each to a path hit. Summing at most \(4\log b\) sizes gives \(25600/(\alpha^2\log b)\).

## Limits

I did not verify all concentration estimates in Lemma 6.1 or the later construction of the lists for the graph conjecture. There is no small explicit threshold here. Ranking without a reserve can orphan labels.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Consider cutting closed strands in a character expansion and rejoining along a forest. Kill the idea if short plaquette loops have only boundedly many cuts or if the rejoining changes the representation contraction. The list-size condition already fails for individual plaquettes. Failed at that scale.
