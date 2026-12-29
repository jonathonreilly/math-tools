---
name: Short intervals that reach joins of two flags
does: Preserve paths to every target close to a two-flag join while bounding the rank span of admissible first steps.
use_when: A local correction must respect many earlier choices and complete each pair of allowed moves to a diamond.
kind: local-to-global
field: Modular lattices and graph algorithms
status: proved
checked: Codex rederived the argument for a lattice with a modular rank function and checked the extra unit of slack
source: https://hexagonmath.org/pdf/2612.07827v1 Chapter 41, Corollary 41.6 and Lemma 41.10, pp. 512–515
found: 2026-12-26
---

## Statement

PROVED for the paper's chart. CHECKED lattice form with height increasing upwards. Let a finite-length graded lattice have integer height \(h\) with \(h(A)+h(B)=h(A\wedge B)+h(A\vee B)\). Take two saturated finite ascending chains starting at \(B\). Fix integers \(t,w\ge0\). At \(X\) define
\[
 \delta_X(A)=h(X\vee A)-h(X).
\]
Form \(H_X\) by joining \(X\), the element \(B\) if \(\delta_X(B)\le t\), and every member \(A\) of either chain with \(\delta_X(A)\le w+1\). Allow a cover step from \(X\) precisely when its endpoint lies below or at \(H_X\).

* \(h(H_X)-h(X)\le\max(t,2w+2)\). Any two distinct allowed covers have allowed cover steps to their join.
* Take \(C=A_1\vee A_2\) with one member from each chain. If \(E\le C,\ h(C)-h(E)\le w,\ Z\le B\wedge E,\ h(B)-h(Z)\le t\), there is an allowed saturated path from \(Z\) to \(E\).

## Why it works

CHECKED. The valuation identity gives \(\delta_X(A)=h(A)-h(A\wedge X)\), decreasing as \(X\) rises. Thus upper endpoints are monotone. If any chain member qualifies, the two largest qualifying members suffice, and their costs add at most \(2w+2\). Distinct covers have a join just one step above either by the same identity.

If \(Z\le X<E\) and \(E\wedge H_X=X\), every \(A\le C\wedge H_X\) obeys \(E\wedge(X\vee A)=X\), so \(\delta_X(A)=h(E\vee A)-h(E)\le w\). Start at \(B\) which is included by the first rule. Each next chain position up to the specified \(A_i\) raises the cost by at most one, hence is included too. This forces \(E\le C\le H_X\), a contradiction. Take a cover below \(E\wedge H_X\) and repeat.

## Limits

CHECKED. For \(w=0,t=0\), two chains from zero to different lines generate a plane. Threshold zero on the chain members would allow no initial step. The bound concerns the rank of the available choices at one step, not total path length. A plain submodular rank need not give the meet equality. The group chart establishing these hypotheses was not rebuilt.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. A hierarchy of conditional expectations would need an actual modular rank valuation on the two families of subspaces. Counting coarse degrees of freedom alone gives no decay.
