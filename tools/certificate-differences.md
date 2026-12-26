---
name: Finite-difference closure of auxiliary certificates
does: Update a polynomial state and its verification intermediates by one simultaneous additive edit.
use_when: Preparing an increment creates new persistent quantities which themselves need increments.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked strict degree descent with repeated factors and simultaneous updating on the old state.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-PCP-for-PPAD-conjecture-a-quasilinear-reduction-September-25-2026/paper.pdf §5, closure under finite differences, §7, persistent families
found: 2026-12-26
---

## Statement

PROVED in the outer encoding. CHECKED payload version. Over a field, at a fixed public frame take a finite list of products of at most $d$ affine-linear functions of a vector $b$, including all subproducts. Persistent arrays are fixed linear images of these products, assigned the maximum occurrence count used by their recipes. Fix finitely many public additive edits $h$ independent of $b$. Suppose all linear programs, including their checks, have intermediates linear in their inputs with public coefficients. One can augment the state so each positive-degree slot has a prepared increment for every edit, including slots introduced to prepare or check increments. The dependency depth in **degree** is at most $d$. For fixed $d$, polynomial description growth per tier gives polynomial total growth.

## Why it works

PROVED. For $F_S=\prod_{a\in S}l_a(b)$, indexing occurrences, let $u_a=l_a(b+h)-l_a(b)$. Then
$$\Delta_hF_S=\sum_{\varnothing\ne A\subseteq S} F_{S\setminus A}\prod_{a\in A}u_a.$$
Push these increments through the same linear maps. Every added slot depends only on lower-degree primaries. Repeat for all new stages down to constants. With all increments prepared on the old state, add each slot's designated increment simultaneously.

CHECKED. Two equal occurrences give $2lu+u^2$, including in characteristic two. Merging their labels before expanding would lose terms. One may select the edit adaptively from the prepared list.

## Limits

Changing routing coefficients with the private state invalidates the linear step. The obvious expansion costs up to $2^d-1$ terms per product. This statement supplies no locally testable code, reversible scratch schedule or smooth read bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use for the exponential Wilson weight. A finite polynomial truncation could update loop identities, but an uncontrolled remainder per plaquette can grow with volume. Test the remainder on both tori before using any resulting certificate.
