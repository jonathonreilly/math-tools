---
name: Marking deficient Hall sets before greedy separation
does: Reduces simultaneous separation constraints to a small core whose letters can be assigned arbitrarily.
use_when: Each pair can be separated at any shared coordinate and the alphabets are large.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked the disjoint charges and the precoloured degeneracy argument.
source: https://github.com/jrusakie/erdos-278/blob/b1e5f295b2edd01eaf8421de78656d57e7e7c606/278.pdf pp. 5–6, Lemma 7 and Theorem 6
found: 2026-12-26
---

## Statement

**PROVED** (form abstracted from Lemma 7). Each of \(r\) objects has cells at some coordinates \(j\) with alphabet size \(p_j\ge3\). There is a prescribed set \(E\) of pairs to separate by unequal letters at some shared coordinate. With \(d_j=\lfloor(p_j-1)/2\rfloor\), one can mark cells of total cost \(\sum_{\rm marked}d_j\le |E|\) using only incidences. Every assignment on the marked cells extends to separate every pair in \(E\) having at least one free cell at a shared coordinate.

## Why it works

**CHECKED** Give each pending pair all its free shared endpoints as options. Match demands to options with capacities \(d_j\). On failure mark the whole neighbourhood of a Hall-deficient set. Its cost is smaller than the number of demands now permanently removed. On success orient each assigned pair from its paying endpoint on the assigned coordinate. In any subset of free vertices internal edges plus edges to marked vertices are at most \(d_j\) times its size since marked vertices never pay. Some free vertex has degree at most \(2d_j<p_j\) including marked neighbours. Peel and insert in reverse order.

## Limits

A pair with only marked shared cells can fail. For base-\(p\) digits with \(p>T\ge2\) and \(p\) prime, at most \(2|E|/T\) marked cells suffice. Smaller primes require separate treatment. I did not check the listing lower bound.

## Tried on

- Erdős 278 (2026-12-26) — PROVED use for enumerating minimal meeting graphs. Keeping marked labels from a minimal graph can only delete meetings, hence preserves it.
- Yang–Mills (2026-12-26) — ARGUED no use without independent free labels. Shared link holonomies cannot generally be recoloured one cell at a time.
