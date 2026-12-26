---
name: Pack exterior balls from forbidden path lengths
does: Turn partial exclusions on exterior paths into a weighted clique certificate that no ambient graph with the given expansion and independence bounds can realize the pattern.
use_when: A small forced subgraph is known but its other edges and the size of its exterior are unknown.
kind: computation-to-proof
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by reimplementing the finite deductions and reproducing all 42 parameter counts and all 3099 exclusions in Python.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cycle-clique-Ramsey-numbers-September-25-2026/Cycle-clique-Ramsey-numbers-September-25-2026.pdf §5 size test, §6 separation, §9 patterns, outside paths, packing and strengthening
found: 2026-12-26
---

## Statement

**PROVED.** Let \(k\ge5,\ 3\le t\le k\) be integers. Assume a finite simple \(G\) has no \(C_{k+1}\), clique number at most \(t\), independence number at most \(k\), and \(|N[I]|\ge k|I|+1\) for every nonempty independent \(I\). Fix \(X\subseteq V(G)\) of size \(n\). For distinct \(i,j\in X\) let \(M_{ij}=M_{ji}\) contain any certified impossible numbers of interior vertices on a simple \(i,j\) path whose interior is outside \(X\). Use empty diagonal. Zero forbids an edge.

At each \(i\) offer the singleton of radius label \(-1\) and weight one. Set \(b_0=k+1-n+\#\{j:0\in M_{ij}\}\). If \(b_0\le0\) offer nothing else there. Otherwise set \(u_0=1+\mathbf1_{b_0\ge t}\). For \(r=1,2\), define
\[
 T_r=\#\{j:[1,r]\cap\mathbb Z\subseteq M_{ij}\},\quad
 b_r=\max(b_{r-1},ku_{r-1}+1-n+T_r),
\]
\[
 u_r=\max(u_{r-1},1+\mathbf1_{b_r>t}+\mathbf1_{b_r>\max(k,2t)}).
\]
Raise \(u_r=1\) to two if \(b_{r-1}=b_r=t\) and \(k+1-n+T_r\ge t\). Offer radii \(0,1,2\) with weights \(u_r\).

Any choices at distinct bases have total weight at most \(k\) if each pair satisfies the following rule. Require \(0\in M_{ij}\) for two singletons. Otherwise require **all** integers \(1,\ldots,r+s+2\) in \(M_{ij}\), where \(r,s\) are the two labels.

## Why it works

A nonnegative radius denotes the ball in \(G-X\) about \(N(i)\setminus X\). The degree bound gives \(b_0\). A clique of size \(t\) there would extend through \(i\). A closed neighbourhood of an independent set in the previous ball misses at least \(T_r\) members of \(X\), giving the size recurrence. In the equality exception, a clique at radius \(r\) would be the very same \(t\)-clique at radius \(r-1\). Each of its vertices needs at least \(k+1-t\) neighbours inside \(X\), forcing adjacency to all available vertices including \(i\).

A set of size \(>\max(k,2t)\) has an independent triple. Otherwise disconnection would leave two cliques. A cutvertex would leave two cliques of size \(t\) and would see an entire one, impossible. In a 2-connected graph with independence at most two, a longest cycle spans, since two attachments of an outside component would have nonadjacent successors both missing that component, or allow a longer cycle. Shorten a cycle of order \(m>k+1\) by a distance-two chord. If none exists, independence forces all step-four edges. Number cyclically from zero and use the blocks \(1,\ldots,m-6\), \(m-2,m-1\), \(m-5,m-4,m-3\) in that order. This omits zero and works down to \(m=7\).

Intersection or an edge between balls gives an outside path with at most \(r+s+2\) interiors by erasing loops. Hence compatible choices give disjoint pairwise anticomplete sets. Their independent sets add. Search for a clique of weight \(>k\) in the compatibility graph.

**PROVED — generating exclusions.**

- Start with the [optimal system](path-system.md) and \(X=S\). Label successive expanded chains consecutively. For \(x<y\) extend from each to either endpoint of its own path, or itself for a clique vertex. Require chosen endpoints \(z<w\). Retain any subset of old paths excluding those with \(x,y\) in their interiors, with \(z,w\) of degree at most one and in different components. Put \(q=\) retained interior count \(+|x-z|+|y-w|\). Let \(e',v'\) count endpoint edges and incident vertices after adding \(zw\). Exclude positive \(d\) with \(L+\mathbf1_{e'\ge e}\le q+d\le k+1-v'\). The order condition prevents the two extended segments from crossing on one old path.
- A required simple path of length \(l\) in \(X\), \(1\le l\le k\), excludes \(k-l\) by cycle closure. Only use established edges. For a trial \(d=0\) require the edge, or for \(d=1\) adjoin a fresh vertex and require both incident edges. Old exclusions stay valid because the exterior shrank. Recompute path exclusions and packing. A forbidden required edge or an overweight clique discharges the trial, adding just its prohibition back on the old bases. Continue to contradiction or stagnation.

**CHECKED — finite calculation.** [Local implementation](../work/openai/b30/forest.py) generates integer partitions of the clique size, then chooses multisets of weighted paths of each order up to reversal with total interior budget at most \(k-t\). It propagates sets of possible path ends indexed by visited sets and searches one base at a time. It adds successful trials sequentially, using only earlier deductions. For \(5\le k\le17,\ \max(3,\lfloor k/2\rfloor)\le t\le\min(8,k)\), counts match all 42 pairs. Of 3,099 patterns, 3,049 fell to initial packing, four more to required paths alone and 46 to trials. Witnesses give each pattern, any trial deductions and the final obstruction. A triple in a packing means base, radius, certified weight.

## Limits

Positive path prohibitions with holes cannot justify separation. Missing required edges are unknown. A failed search proves no realization exists only when it produces a contradiction. Stagnation is inconclusive. The reimplementation checks the arithmetic and combinatorial search, with no Lean verification of this enumeration or external certificate replay.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** For a cluster expansion one could encode incompatible supports, but a single allowed short bridge spoils the separation test. Wilson weights suppress some configurations without forbidding intermediate path lengths.
- **ARGUED — Ramsey goodness for other graph families.** Reuse the exterior argument if the forbidden subgraph gives a size threshold for independent triples. Test tight cliques and the radius-zero equality first. Without that threshold the weights above two must be dropped.
