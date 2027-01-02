---
name: Two deletions in a minimal projection obstruction
does: Bound a projection deficit after two intersecting coordinate slices are removed.
use_when: A Hall obstruction is minimal but the first deletion destroys minimality.
kind: counting
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex by an injection on parallel lines and projection additivity
source: https://hexagonmath.org/2612.09499v1 §§2–4, especially Lemmas 3.2–3.3 p. 4
found: 2026-12-29
---

## Statement

PROVED. For a finite set P of k-tuples, \(k\ge2\), write \(\Delta(P)=|P|-\sum_i|\pi_i P|\) with \(\pi_i\) deleting coordinate i. Let \(H_d(n)\) be the maximum deficit of any n distinct d-tuples, allowing unrestricted alphabets, with \(H_d(0)=0\). Assume P inclusion-minimal with positive deficit. A slice fixes a coordinate to a value occurring in P. Delete a slice of size t, then another distinct slice originally of size v with u surviving points. With \(m=|P|\),
\[
 v/2\le u\le v,\quad
 1\le H_{k-1}(t)+H_{k-1}(u)+H_k(m-t-u).
\]
Each original slice is deficient when treated as a set of \((k-1)\)-tuples.

## Why it works

For any slice split, all projections except removal of the fixed coordinate separate the two pieces. That exceptional projection includes the remainder's projection. Thus deficit is at most the lower-dimensional slice deficit plus the remainder deficit. Apply twice, using minimality only on the first remainder. No occupied axis line in P can be a singleton, since removing that tuple loses at least one projected view. For different axes, move each intersection point along the first axis to a different tuple on its line. Distinct lines give distinct survivors of the second slice. Parallel slices are disjoint.

## Limits

The second remainder need not be critical. One still needs sharp bounds for H. In the proper-color case, if only one slice has size at most \(m/(k+1)\), its removal leaves at most k labels per axis. More than \(k^k-k^{k-2}\) remaining tuples forces all k palettes disjoint since a shared label excludes \(k^{k-2}\) positions in a full box. I did not replay the finite cases or the reported Lean proof.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. A continuous Gibbs density supplies neither a minimal Hall obstruction nor unit loss per deleted point.
