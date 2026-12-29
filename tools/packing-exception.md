---
name: One missing domination constraint with a packing witness
does: Increase the count of minimum solutions strictly while preserving the optimum per copy.
use_when: Tight disjoint neighborhoods certify the minimum and a boundary vertex lies outside the packing.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED the splice and the star of copies by hand.
source: https://doi.org/10.5281/zenodo.25651474 pp. 4–5, Lemma 3.2 and Theorem 4.1
found: 2026-12-26
---

## Statement

PROVED. Let \(F\) be a nonempty finite forest without isolates. A total dominating set meets every open neighborhood. Let \(t\) be its minimum size, \(M>1\) the number of minima. Suppose \(P\) consists of \(t\) vertices with disjoint open neighborhoods. For \(b\notin P\) let \(R_b\) count size-\(t\) sets meeting every neighborhood except possibly \(N(b)\). For \(k\ge1\) one can join \(k+1\) copies by \(k\) edges preserving minimum \((k+1)t\) with at least \(R_b^k\) minima. If no neighbor of \(b\) is in every minimum, \(R_b>M\), and two copies admit at least \(M^2+1\) minima.

## Why it works

CHECKED. Fix a minimum on the bipartition side containing \(b\). On the other side use, in each component of \(F-b\), a minimum avoiding its unique neighbor of \(b\) if present. Each constraint except \(b\)'s sees one intact minimum. Every packing block therefore still contributes one vertex, and there are no choices outside the blocks. This creates the extra solution. Some minimum contains \(a\notin P\) since \(M>1\). Join that central \(a\) to each outer \(b\). Packing blocks are unchanged and \(a\) supplies all missing constraints. For two copies all old pairs remain valid as well.

## Limits

A cycle can put several neighbors in one component, defeating independent choices. Existence of the packing and of a suitable \(b\) under the paper's normalized hypothesis are separate lemmas. No automated replay.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A Wilson interface has cycles and extensively many constraints. A single external repair does not preserve its weight.
