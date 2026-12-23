---
name: One polynomial list for many partially visible inputs
does: Correct many local polynomials with linear combinations of a common short list.
use_when: Each variable is invisible to few observers and the groups of observers are disjoint.
kind: construction
field: Multiparty communication
status: proved
checked: Codex by hand, checked monomial isolation and coefficient count
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000161-shallow-functions-sums-of-products/tex/referee.tex#L149-L168 (Merging, auxiliary list lemma)
found: 2026-12-22
---

## Statement

PROVED construction, CHECKED with the exact coefficient count. For $N\ge1$ polynomials $Z_a$ of degree at most $d$ over $\mathbb F_2$ and disjoint teams $P_a$, let each observer see a specified set of variables. Suppose each variable is unseen by at most $\Delta$ observers. With $b=\lceil\log_2 N\rceil$ a common list of at most $\sum_{j=0}^{\min(b,d\Delta)}\binom bj$ polynomials of degree at most $d$ suffices. Each $Z_a$ plus some linear combination of the list then uses only variables seen by every member of $P_a$.

## Why it works

CHECKED. Give teams distinct binary addresses of length $b$. For each monomial of $Z_a$, at most $d\Delta$ teams contain someone missing it. For every such team other than $a$ choose an address bit separating it from $a$. Multiply the literals agreeing with $a$ there. Add the original monomial times that address polynomial to an accumulator. Multilinearize the address bits and broadcast the coefficients. Evaluating at address $a$ cancels its own terms and introduces only visible ones.

## Limits

No assertion that nonlinear functions of the corrections split linearly. The note uses further bilinear identities for that step. I did not check those in full or replay Lean.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as bookkeeping for bounded-degree sign expansions. Reject when terms can touch an unbounded number of hidden blocks. The list length then loses its advantage.
