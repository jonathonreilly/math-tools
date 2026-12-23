---
name: Fixed points by peeling determined coordinates
does: Gives a unique fixed point without continuity or a subset witnessing failure of well-founded dependence.
use_when: A response rule acts on globally constrained bit configurations.
kind: logic
field: Infinitary logic
status: proved
checked: Codex checked the transfinite invariant-fibre argument and noncompact failure
source: https://hexagonmath.org/2612.05850v1 §6, Lemma 6.1 (12)
found: 2026-12-22
---

## Statement

PROVED · For \(M\subseteq\{0,1\}^I\) and \(f:M\to\{0,1\}^I\), a well-founded strict partial order in which each \(f_i\) depends only on its predecessors exists iff there is no nonempty \(J\subseteq I\) such that, for every \(i\in J\), some pair in \(M\) agrees off \(J\) but has distinct \(f_i\). The pairs may vary with \(i\). Given this order, if \(M\) is nonempty compact in the product topology and \(f(M)\subseteq M\), then \(f\) has exactly one fixed point.

## Why it works

CHECKED · Mark every coordinate determined by previously marked coordinates, taking unions at limits. At stabilization any unmarked set is a witness. Conversely its least-rank member would contradict a guarding order. Well-order by marking stage. In a nonempty invariant closed fibre with earlier coordinates fixed, the next output is constant. Imposing that bit on the input retains the entire image of the preceding fibre. Intersect at limits by compactness. The final invariant singleton is unique by first difference.

## Limits

Single-bit flip tests miss constrained pairs. Compactness matters. On finite-support binary sequences insert 1 at the front and shift right. Dependence is well founded, yet the only possible fixed sequence is absent. I did not check the later coding of external guards for definable proposals.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A finite Wilson marginal recursion with unresolved reciprocal dependence has precisely the obstruction \(J\). Uniqueness of a deterministic assignment would still give no decay rate.
