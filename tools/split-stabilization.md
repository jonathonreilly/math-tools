---
name: Stabilizing a resource split by matching one extra unit
does: Prove eventual equality of recursive game trees when a resource can be distributed arbitrarily between children.
use_when: Local sizes decrease on splits but their sum can increase through shared boundary data.
kind: local-to-global
field: Combinatorial game theory
status: conditional
checked: Codex checked both directions of the threshold argument including a zero share.
source: https://hexagonmath.org/2612.06821v1 §§3–4 orientable general bound under the transition axioms
found: 2026-12-26
---

## Statement

PROVED under model hypotheses. Consider finite impartial positions with regions of local size $L\in\mathbb N$ and orientable genus $g\ge0$, and a strictly decreasing global natural rank. Compare identical positions differing in one genus. Assume at $L\le3$ every genus is bisimilar in every context. External moves preserve this genus and do not increase the local size. Internal one-region updates lower $L$ by one and either keep $g$ or spend one handle when $g\ge1$. A split permits every allocation $k,g-k$ with child sizes $L_i\le L-1$, $L_1+L_2\le L+2$. Require all these templates, other updates and legality to be independent of the changed genus except for the stated resource rules. Then $g$ and $g+1$ give bisimilar positions for $g\ge T(L)=\max(0,L-3)$.

## Why it works

CHECKED. Induct on the global rank. Single updates preserve the threshold. For a split at $L\ge4$, $T(L_1)+T(L_2)\le L-4$ if both exceed size three by the sum bound, and also if either is smaller by the individual bound. In an allocation of $g$ at least one child has reached its threshold, so add the unit there. In an allocation of $g+1$ at least one child strictly exceeds its threshold, so remove a positive unit there. Apply induction in the full sibling context.

## Limits

Small-size equivalence is an input. A model allowing only certain allocations, or one in which a move elsewhere can increase local size, needs another argument. This does not verify geometric realizability of the axioms. The isolated and nonorientable bounds require additional rules. The §4 bridge example has $m$ shared vertices and two other lives. Cutting between the latter gives two children of size $m+1$ from a parent of size $m+2$. For $m\ge3$ this violates the sum hypothesis. See [boundary counts](boundary-split.md) for a larger threshold without that hypothesis.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Splitting representation labels has fusion restrictions and multiplicity weights, so the free redistribution assumption fails.
