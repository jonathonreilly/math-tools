---
name: Row and column moment bounds on a matching
does: Sublinear moments controlled on single rows and columns persist on a selected large matching.
use_when: A putative embedding has tree-adapted square functions that vanish at each fixed vertex.
kind: comparison
field: Banach space theory
status: proved
checked: Conditional averaging, tail cost and final factor two by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §7, Lemma 7.1, pp. 44–46
found: 2026-12-22
---

## Statement

PROVED. On a countable rooted tree of finite paths with no infinite branch, put independent fair bits at nonroot vertices and write $P_t$ for the ancestor path to $t$. Suppose $0<a<1$, $Q_{ij}=\sum_t q_{ij,t}$ for $i,j\in\mathbb N$, with $q_{ij,t}\ge0$ measurable in the bits of $P_t$, tending to zero in probability as $j\to\infty$ for fixed $i,t$. Assume $Q_{ij}^a$ uniformly integrable and
$E(\sum_{(i,j)\in D}Q_{ij})^a\le A|D|^a$
for every finite subset of one row or one column. For each $k\ge1,\epsilon>0$ there exist $k$ pairs $M$ with distinct rows and distinct columns satisfying
$$E(\sum_M Q_{ij})^a\le(2A+\epsilon)k^a.$$

## Why it works

PROVED. Put mass $E[q_{ij,t}/(1+Q_{ij})]$ at each path. Take successive weak-star limits in columns then rows. Capture the limiting mass in a finite ancestor set. Select disjoint groups of boundary roots for the different rows, using clopen cylinders to avoid earlier groups. Split each truncated entry into its group and remainder, conditioning on the finite common ancestor set. Column averaging controls the first component. For the remainder take a row subsequence escaping every previous finite group, using vertexwise vanishing, then apply row averaging.

CHECKED. For truncation at $H$, conditional independence of disjoint pieces gives centered average $L^2$ error at most $H/\sqrt l$ over $l$ terms. The two limits cost $A$ each by subadditivity. Choose distinct indices near these conditional limits. Removing truncation costs at most $k\sup E[Q_{ij}^a1_{Q_{ij}>H}]$, which can be made small after fixing $k$.

## Limits

This selects one matching. It gives neither all matchings nor a finite search radius. I did not verify every intermediate subsequence estimate or the distinct $p>2$ argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Conditioning on a fixed finite ancestor set does not generally separate Wilson plaquette dependencies.
