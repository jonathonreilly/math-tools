---
name: Hiding repeated detours inside a simple suffix
does: Increase the length of a directed product cycle by a chosen multiple of three and keep a return triangle for iteration.
use_when: One factor can revisit a base vertex and a second can separate all repetitions in one time window.
kind: construction
field: Directed graph theory
status: proved
checked: I checked the boundary case of a zero-length filler and disjointness of the new triangle.
source: https://arxiv.org/pdf/2612.35806v1 Definition 3.2 and Lemma 3.5, PDF pp. 6–8
found: 2026-12-26
---

## Statement

**PROVED** in the synchronous product construction. A simple directed cycle of length \(\ell\) in the first graph meets a directed triangle only at their common base \(c\). In the second graph a simple \(p\)-cycle through \(e\) meets a triangle there and nowhere else. Also require directed 4- and 5-cycles through \(e\). For an integer \(j\ge1\) with \(3j<p\) and \(q=\ell+3j-p\) either zero or at least three, the directed product with simultaneous steps contains a simple \((\ell+3j)\)-cycle meeting a triangle just at \((c,e)\).

## Why it works

**CHECKED.** Run the first long cycle once, then its triangle \(j\) times. In the second coordinate first fill \(q\) steps by closed walks of lengths 3, 4 and 5, or take the empty walk. End with the entire \(p\)-cycle. Since \(q<\ell\), the last \(3j\) positions before closure are distinct nonbase vertices in that second cycle. This separates all repeats within the detour. A collision with the first lap would have first coordinate \(c\), whose original partner was \(e\). Finally pair the two triangles. Their two nonbase pairs are absent from the new cycle because the first-coordinate detour occurs only with nonbase partners on the second long cycle.

## Limits

**CHECKED.** Equality \(3j=p\) puts both bases at the start of the detour. A filler of length one or two is unavailable in general. For multiplicative length growth see [phase shifts](cycle-phase.md).

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Distinct paths in a product do not identify their contribution to a difference of logarithms.
