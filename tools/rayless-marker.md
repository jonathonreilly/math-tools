---
name: A rayless marker turns descent into incomparability
does: Convert a strictly descending chain of countable graph minors to an antichain by appending increasing numbers of one component.
use_when: Connected objects descend in one order and a disjoint component can count copies in the opposite order.
kind: construction
field: Infinite graph theory
status: proved
checked: Codex checked both order directions, the recursive packing contradiction and the witness union. Rank and suspension results taken as cited.
source: https://arxiv.org/pdf/2612.37394v1 §§2–3, Lemmas 3.2–3.3, Theorem 3.4 and Proposition 3.5, PDF pp. 4–6
found: 2026-12-29
---

## Statement

PROVED · In the class of countable simple graphs, or its rayless subclass, a strictly descending infinite minor chain implies an infinite minor antichain. Here \(F\preceq H\) means that vertices of \(F\) have pairwise disjoint nonempty connected branch sets in \(H\), with edges between sets for all edges of \(F\). A ray is a one-way infinite simple path. Disjoint union is denoted by \(\sqcup\).

The reusable step needs just connected \(D_1\succ D_2\succ\cdots\) and a nonempty connected \(R\) incomparable with each \(D_i\), with \(R\sqcup R\npreceq R\). Then \(D_i\sqcup iR\) form an antichain.

## Why it works

CHECKED · In a model from index \(i\) to \(j\), connectedness and incomparability force the chain component into \(D_j\), so \(i\ge j\). Each marker needs a separate marker component, so \(i\le j\).

PROVED · Any nonempty connected rayless \(R\) works for the packing condition. Otherwise keep splitting the second of two models by minor transitivity. This produces infinitely many disjoint connected subgraphs each carrying \(R\). A finite reducing set misses one. CITED · Schmidt rank is zero on finite graphs and otherwise the least ordinal admitting a finite deletion with all remaining components of smaller rank. It exists on rayless graphs and is minor monotone. Thus the missed model contradicts rank decrease. Finite \(R\) follows by vertex count.

PROVED · Pass to a tail with constant ray status and add three successive universal vertices to each term, retaining \(D_0\) as well. CITED · Suspension reflects the minor order. If rayless, use a tree of rank one higher than \(D_1\). Build a rank-\(\alpha\) tree by rooting countably many copies of every earlier tree at a new vertex, starting with a singleton. Rank excludes one direction, triangles the other. If all contain rays, \(D_1\) misses the infinite clique by strict descent from \(D_0\). It therefore misses a countable rayless graph. Suspend that graph to give \(R\).

CITED and reproved in Thm 3.4 · For the last implication, otherwise extend finite clique branch sets while preserving extendibility by every rayless graph completely joined to the clique. If every one-step finite extension fails, take the disjoint union of their countably many forbidden witnesses and suspend once. The old extension property realizes it. Shrink the new clique sets to finite connected pieces retaining old pieces and edge endpoints. This selects an extension whose own forbidden witness is present. Increasing unions give an infinite clique minor.

## Limits

The missing-graph argument uses countability twice. A marker that can house two copies defeats the counting proof. No control of tree-width under repeated suspensions is asserted.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No use seen for Wilson pressures. Disjoint summands with a rigid capacity constraint do not model interacting boxes.
- ARGUED · Thomas's countable graph minor conjecture (2026-12-29) — reduces a failure by descent to a failure by antichain. Existence of either remains open in this source.
