---
name: Compression of two-edge cuts in matrix graph sums
does: Bound connected signed contractions without a constant per eliminated two-edge cut.
use_when: Free indices have even valence at least four and taking absolute values destroys operator bounds.
kind: bound
field: Combinatorial analysis
status: proved
checked: CHECKED the spanning-tree exponents and preservation of all four norm bounds
source: https://hexagonmath.org/2612.05821v1 §4 Lemma 3 pp. 8–10
found: 2026-12-22
---

## Statement

PROVED. On a connected finite oriented multigraph with $e$ edges (loops allowed), place a real $N\times N$ matrix on each edge. Sum the products of $A_{ij}$ over all free vertex labels in $[N]$, with coincidences allowed. Suppose each matrix has operator norm at most one, entries bounded in modulus by $m\le\rho\le1$ with $\rho>0$, every row and column of squared Euclidean norm at most $\rho$, and
$$\sum_{ij}|A_{ij}|^4\le U,\qquad \sum_i|A_{ii}|^2\le U.$$
Every free vertex has even degree at least four, counting loops twice. The sum in absolute value is at most $U\rho^{\max(0,(e-4)/4)}$ if all vertices are free, and $m\rho^{(e-1)/4}$ if exactly two are fixed and both have odd degree.

## Why it works

Squared absolute entries sum along a rooted tree for cost $\rho$ per edge by leaf deletion. On an unrooted unicyclic graph with $v\ge2$ vertices use two Hilbert–Schmidt factors on the cycle and row sums elsewhere for $U\rho^{v-2}$ (a loop uses the diagonal bound). With two disjoint spanning trees augment each by one edge and use Cauchy–Schwarz. For one vertex use the diagonal square budget on two loops and the entry bound on all others. For two marks identify them as a root for the tree search and bound one extra edge by $m$.

Otherwise the Nash-Williams–Tutte criterion and parity give a minimal free set with two outgoing edges. If it has $v$ vertices and $s$ internal edges, $s\ge2v-1$. A partition into $b\ge2$ parts has at least $2b-1$ internal crossing edges, so two trees fit. Sum the interior into $F_{ij}$ at the two attachments, using a diagonal matrix if they coincide. Root both trees at one end and use $m$ on a spare edge. Row and column absolute sums are at most $m\rho^{s-v}$. Augment one tree instead and sum the squared row bounds over roots for $\|F\|_F^2\le U\rho^{2s-2v-1}$ if $v\ge2$, or $U\rho^{2s-2}$ for a single vertex. Both are at most $U\rho^{(s-1)/2}$.

Replace the passage by $G=\rho^{-(s+1)/4}AFB$. The scaled middle factor has operator norm at most one. The outer row and column bounds give $|G_{ij}|\le m$. Also $\|G\|_F^2\le U/\rho$, hence $\sum|G_{ij}|^4\le U$. For the diagonal use $\sum_i|G_{ii}|^2\le\rho^{1-(s+1)/2}\|FB\|_F^2\le U$. Recurse with $s+1$ fewer edges and that power of $\rho^{1/4}$ earned.

## Limits

Entrywise absolute values of the final effective matrix product can lose the norm bound. Distinct-label sums need a separate exclusion argument. The estimate applies graph by graph and gives no control of the number of graphs. CITED the tree-packing criterion.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Open and worth testing. After subtracting quadratic contractions, try retaining signs in one scale of a connected Wilson expansion. Check the smallest two-legged piece with a cubic gauge vertex first. Odd free degree or a diagonal square sum proportional to the lattice volume defeats this application. A Gaussian or Abelian test alone cannot establish the gap.
