---
name: Simultaneous Gram constraints from marked paths
does: Strengthen switching identities for matching signatures by imposing complete positivity for every common path deletion.
use_when: Two matchings superpose into alternating paths and deleting specified paths leaves the same residual graph in both colors.
kind: bound
field: Combinatorics and counting complexity
status: proved
checked: CHECKED by Codex on the parity rule, path multiplicity and a sign obstruction for invariant tensors
source: https://hexagonmath.org/2612.08295v1 §2, simultaneous path matrices and dual certificate
found: 2026-12-26
---

## Statement

PROVED. On a finite graph with ports \(E\) (edges with one incident vertex), weight a matching by the product of its nonnegative edge weights and nonnegative fugacities of uncovered vertices. Write \(f(S)\) for total weight using exactly ports \(S\). The following holds for even entries of any coordinatewise limit of nonnegative multiples of such signatures.

A mark \(m\) is a disjoint signed pairing of some ports \(D_m\). Use row and column indices \(U,V\subseteq E\setminus D_m\) with cardinality congruent modulo two to the number of plus pairs in \(m\). Let \(R_m(U,V)\) consist of records with common set \(U\cap V\) and pairing \(m\) augmented by any pairing of \(U\triangle V\). Each added pair is positive if it has exactly one endpoint in \(U\), negative otherwise. There is **one** nonnegative table \(d_\rho\) such that
\[
 K_m(U,V)=\sum_{\rho\in R_m(U,V)}d_\rho,\qquad
 K_\varnothing(S,T)=f(S)f(T)
\]
and every \(K_m\) is a sum of outer products of entrywise nonnegative vectors.

## Why it works

First project to even ports. Order the vertices \(v_i\), attach a unit triangle \(a_ib_ic_i\) at each via an edge \(v_ia_i\) weighted by the old fugacity, and link \(c_i\) to \(b_{i+1}\) by unit edges. Set all fugacities to zero. Uncovered old vertices must take the attachment. At each unused attachment the remaining triangle must cover \(a_i\), so the shortcut \(b_ic_i\) is forbidden there. The residual path has a unique perfect matching precisely for even port count.

In a superposition of two perfect internal covers, fix one coloring per record. Switching a path preserves product weight, so a record contributes once to each compatible ordered pair. For fixed marked endpoint colors remove the paths and their vertices. Both colors complete independently on the same graph, giving \(\sum_P w(P)z_Pz_P^t\). Each record is bounded by an unmarked product and the fixed-size completely positive cone is closed.

Dual test. For symmetric \(A\) sum its ordered entries containing record \(\rho\) at the empty mark. If for every record this dominates the analogous total over marks of copositive matrices \(H_m\), then \(f_{\rm even}^t A f_{\rm even}\ge0\), by multiplication by \(d_\rho\) and summation.

## Limits

CHECKED. A plus pair uses one port of each color. Negative pairs change each count by zero or two. Marking \(13^+\) or \(24^+\) in \(12,34\) shares the record containing both, with no factor of two. Separate tables lose the obstruction. I did not verify the large Vámos separator.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED failure for three naive singlet pairings. Put \(a=\epsilon_{12}\epsilon_{34}, b=\epsilon_{13}\epsilon_{24}, c=\epsilon_{14}\epsilon_{23}\) for the antisymmetric two-dimensional tensor with \(\epsilon_{01}=1\). Then \(a-b+c=0\), each squared norm is four, and the three pairwise products are \(2,2,-2\) in cyclic order. Their negative product survives rephasing. One cannot use all three as nonnegative Gram vectors. This leaves other regroupings open.
