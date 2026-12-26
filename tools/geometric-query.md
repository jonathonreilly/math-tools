---
name: One-symbol queries for geometric suffix weights
does: Encode many bits as inversion counts that a single symbol converts to approximably distinguishable decreasing triples.
use_when: An approximate streaming counter must answer every continuation from one common state.
kind: counterexample
field: Streaming complexity
status: proved
checked: CHECKED by Codex by classifying triples and bounding the suffix with a strict geometric sum
source: https://hexagonmath.org/2612.08346v1 · §4, value-separated query and last-disagreement argument
found: 2026-12-26
---

## Statement

PROVED. For positive integers B,L a deterministic one-pass counter of strictly decreasing index triples on streams of length $2B(2^L-1)+1$ over an ordered alphabet of $B(2^{L+1}+L-2)$ symbols, with output $K\le\widehat K\le(1+1/(2B))K$ for true count K, requires at least BL bits of state.

## Why it works

Use L levels of B bits each, with radii $2^{L-1},\ldots,1$. Give each bit an increasing interval of fresh symbols above all previous intervals, reserving its minimum q as query. Emit the next 2R symbols in order for zero or with increasing halves exchanged for one. No block has a descending triple. Only a one has inversions, exactly $R^2$.

CHECKED. No inversion crosses blocks. Appending the queried q completes precisely the inversions of its own and later blocks. At the last differing bit two strings have the same later weight W, at most $(B-1)R^2+B(R^2-1)/3<2BR^2$. Thus $(1+1/(2B))W<W+R^2$. The two possible output intervals are disjoint, forcing all prefix states distinct.

## Limits

The approximation is one-sided and the construction is for these parameters. The analogous randomized reduction needs the receiver to know later bits and invokes a CITED augmented-index lower bound. I did not replay the paper's Lean modules.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No evident use. A lower bound on memory for arbitrary streams would not constrain an analytic estimate for one family of transfer operators.
