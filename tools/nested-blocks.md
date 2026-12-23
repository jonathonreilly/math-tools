---
name: Conditional covers for ordered matchings
does: Turn an ordered block coloring into an upper bound on every monochromatic nonnested matching.
use_when: Different edge types force incompatible choices of a small vertex cover.
kind: counting
field: Ordered Ramsey theory
status: proved
checked: Codex checked the ordered containment test, exceptional fractional cover and rounding.
source: https://hexagonmath.org/2612.05761v1 §§2–3, weights and proof of the main theorem
found: 2026-12-22
---

## Statement

PROVED by cases in the paper. CHECKED general form. Partition a finite ordered vertex set into consecutive blocks $B_i$ of sizes $b_i$. Record each edge as $(i,j)$ with $i\le j$. For each color take its type set and join types $(i,j),(k,l)$ in a conflict graph if $i<k\le l<j$ or the reverse. For each maximal independent set $S$ in that graph find nonnegative weights $w_i$ satisfying $w_i+w_j\ge1$ on $S$, including $2w_i\ge1$ for loops. If every such set admits $\sum b_iw_i<n$, no monochromatic matching of size $n$ avoids strictly nested edges.

## Why it works

All edges of conflicting types are nested. Extend the matching's support to a maximal independent set and charge endpoints once. The useful freedom is to change the cover **after** discovering a type. In the paper's main colors an edge going from before $B_k$ to $S_k$ excludes all types avoiding $P\cup S_k$ by strict containment. Without that trigger, $B_k$ covers. In the exceptional color, when both an inner and a long edge occur, weight $Q$ by 1 and $X,P$ by one half. For sizes $q,N-q,N-w$ this costs $N+(q-w)/2\le N+1/2$ if $q\le w+1$. Integrality saves the last half.

## Limits

A shared block at one endpoint need not force nesting. A failing cover test does not exhibit a matching. Enumeration can be exponential. I checked the cover logic, without an independent search for optimal colorings.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Winding paths in four dimensions lack the strict endpoint order.
- Ordered Ramsey numbers for nonnested matchings — open as an optimization method. Search first over type supports, then vary block sizes under the simultaneous cover inequalities.
