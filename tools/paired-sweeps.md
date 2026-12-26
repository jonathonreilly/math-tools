---
name: Perturbing paired threshold sweeps
does: Keeps the entire cut law on an interface fixed during arbitrarily many Lipschitz perturbations with a uniform bound.
use_when: Branching extensions require a bounded supply of functions that can be repeatedly changed and frozen.
kind: construction
field: Metric graph theory
status: proved
checked: Codex checked the two extreme thresholds and the subset-sum invariant by hand. The paper’s global embedding constant was not computed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/L1-Embeddings-of-Graphs-of-Bounded-Treewidth-September-23-2026/paper.pdf §3, trace update, uniform bounds and realization
found: 2026-12-26
---

## Statement

**PROVED.** Let a finite metric space have diameter $\Delta>0$. Start with $N\ge2$ zero real functions on it. At an interface $P$ choose two, $F_i,F_j$, admitting a common weak increasing order there. Replace them by
\[
 f+g,\quad f-g,\qquad f=(F_i+F_j)/2,\quad g|_P=0,\quad
 \operatorname{Lip}g\le L,\quad \|g\|_\infty\le B\Delta
\]
for fixed $L,B>0$. At every finite time each function has Lipschitz constant at most $L(N-1)$ and sup norm at most $B(N-1)\Delta$. For a common $M\ge B(N-1)\Delta$ sum the measures obtained from Lebesgue thresholds $t\in[-M,M]$ by assigning the bits $1_{F_i>t}$. Each step preserves that sum on its current interface, even after averaging with complements.

For $|P|\le k$, at most $q$ frozen pairs per history including temporary ones, $N=2q+k!+2$ suffices to find a free pair at each step. Copying a history at a branch allows different updates on the parent interface for different children.

## Why it works

In the common order the masses are the increments between successive heights including $-M$ and $M$. They are affine, including both constant assignments. The sum is therefore unchanged.

Normalize all heights by $B\Delta$, or all differences at one point pair by $L$ times their distance. The vector $a$ has zero sum. Every subset of size $r$ has sum at most $Q_r=r(N-r)$. If just one updated coordinate is present, its new subset sum is bounded by
\[
 (Q_{r-1}+Q_{r+1})/2+1=Q_r
\]
using the subsets with neither and both updated coordinates. The other sums are unchanged. Singletons and their complements give the desired two-sided bounds. At most $k!$ orders occur after consistent tie breaking.

## Limits

Preservation is local to the interface. The bound is independent of depth but grows with $N$. On a graph with a tree decomposition, neighboring bag laws agree by restriction. Gluing gives edge separation at most $NL(N-1)d$ under the unnormalized cut measure. A lower bound needs another argument.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** The subset invariant could control a fixed list of scalar comparison functions through repeated opposite perturbations. Check first whether the observable is affine on a common order region. Products of Wilson weights are not affine there, and taking the full slice as interface makes the factorial cost unusable.

