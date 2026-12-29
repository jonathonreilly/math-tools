---
name: Removing boundary conditions at a forest separator
does: Bound the number of minimum total dominating sets by a product of ordinary counts with four extra vertices at most.
use_when: An extremal recursion would otherwise introduce separate boundary states.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED both constrained minima and the duplicated vertex count by hand.
source: https://doi.org/10.5281/zenodo.25651474 pp. 7–8, Lemmas 6.1–6.2
found: 2026-12-26
---

## Statement

PROVED. For a nonempty finite forest without isolated vertices let \(n,t,M\) be its order, minimum size of a set meeting every open neighborhood and number of such minima. For integral \(q\ge1,\ t\ge3(q+1)\) there are two such forests with \(t_i\ge q\), \(M\le4M_1M_2\) and totals \((n_1+n_2,t_1+t_2)\) equal to \((n,t)\) or \((n+4,t+2)\).

## Why it works

PROVED. Mark a size-\(t\) open packing (source Lemma 2.1). Cut at one vertex \(v\) leaving at least \(q\) other marks on each side. For the cut take a smallest set with more than \(q+1\) marks whose outgoing edges meet one of its vertices. If too large, group components after removing that vertex until reaching \(q+1\) marks, each component having at most that many. Keep at least a quarter of solutions by fixing a side supplying a neighbor of \(v\), then fixing membership of \(v\).

CHECKED. If absent, retain \(v\) only on the supplying side. If present, duplicate it. Force it on the supplying side with a new leaf, replace a selected leaf by an old neighbor if needed. On the other side attach \(vab\) as a path and include \(a\). Conversely \(b\) forces \(a\), and if \(v\) is absent replace \(b\) by \(v\) before deleting the path. This costs one extra selection in addition to the duplicate. Any cheaper constrained restriction would improve the original. The restrictions recover the original selection.

## Limits

The packing yields the two lower bounds on \(t_i\). The factor four pays for both binary choices. The paper's global approximation constants were not rederived.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Cutting a macroscopic torus entails a growing separator, so paying a constant per vertex loses the desired scale.
