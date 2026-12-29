---
name: Preserving exact code lengths while forcing near attainment
does: Construct a connected graph approaching a rank bound exponentially fast with the original set of attaining lengths.
use_when: Near-optimal products are easy to build but a reduction must preserve exact equality at each length.
kind: construction
field: Zero-error information theory
status: proved
checked: Codex checked the movable-subspace argument and pattern counting
source: https://hexagonmath.org/pdf/2612.07224v1 §6, Lemma 5 and Proposition 6, pp. 7–8
found: 2026-12-26
---

## Statement

PROVED. A fitting matrix has diagonal one and zero entries between distinct nonadjacent vertices. A length \(n\) code separates every pair in at least one such coordinate. Denote its maximum size by \(a_n(A)\). Let a nonempty finite graph \(A\) have fitting matrices of rank at most an integer \(Q\ge1\) over both \(\mathbb F_{41},\mathbb F_{83}\). For any integer \(C\ge2\) construct a connected \(G\) and rank \(Q'\) fitting matrix over the first field such that
\[
(1-C^{-n})(Q')^n\le a_n(G)\le(Q')^n,\qquad
a_n(G)=(Q')^n\iff a_n(A)=Q^n,\quad n\ge1 .
\]
Hence its capacity equals \(Q'\).

The construction works over any two fields given auxiliary graphs \(D,B\) with first-field rank bounds \(u,v\), second-field rank of a fit for \(D\) strictly below \(u\), \(a_1(B)=v\), and a size \(uv\) code for \(D\boxtimes B\). The paper supplies such graphs via §7. To instantiate without their formulas, enumerate finite graph pairs, ranks, matrices and code witnesses over these finite fields until these finite tests pass. Existence from the paper is needed for termination.

## Why it works

Write \(jA\) for disjoint copies and \(\vee\) for complete join. Form \(X=(uA)\vee(QD),\ Y=(vA)\vee(QB)\) and \(G_0=X\sqcup bY\) with \(u/(u+bv)\le1/(4C^2)\). Put \(Q'=Q(u+bv)\). Add a universal vertex. Replacing it by an old letter never destroys separation.

CHECKED. Sum tensor rank bounds separately over the patterns of components. At equality every pattern saturates. For all \(X\), use the second field and factor the two fits in dimension \(uQ\). Full-code tensor columns and rows are dual bases. Those with a \(QD\) letter at a chosen coordinate give a partial sum of outer products with image in a proper subspace there. Move that subspace by any invertible matrix, transforming the corresponding rows inversely. The join leaves all cross entries free. The partial sum stays fixed as identity minus the unchanged terms. Its image must vanish, impossible if it includes a basis column. Hence only copies of \(A\) occur there. Conversely a full \(A\) code fills all patterns using independent copy indices.

Pair every \(X\) position with a different \(Y\) when possible. The auxiliary code and leftover independent \(B\) letters saturate that pattern. The unpaid fraction is at most \(2^n[u/(u+bv)]^{n/2}\le C^{-n}\).

## Limits

The rank inequality must be strict for the excluded side, and the joined sides must share a field. I did not verify the two-prime gadget or the nonlocal-game undecidability input.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. Rank saturation is exact. An exponentially small defect need not determine the structure of an optimizer.
- Shannon capacity of odd cycles (2026-12-26) · ARGUED limited. This separates approximation from attainment in auxiliary graphs. It supplies no missing exact capacity for the seven-cycle.
