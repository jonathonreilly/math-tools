---
name: Eventual separation of a large palette
does: Extract a spanning subgraph of prescribed successor chromatic number from a coloring of a function graph.
use_when: The host has unbounded size and edge deletion is allowed.
kind: local-to-global
field: Infinite graph theory
status: proved
checked: CHECKED by Codex by composing the two colorings and counting forbidden values.
source: https://github.com/Javilop/erdos-739-chromatic-interpolation/blob/61d8121327d58f117780a492f890f3005555d062/paper.tex §2 first proposition and §3 first lemma
found: 2026-12-26
---

## Statement

PROVED. Let \(\mu\) be infinite, \(\kappa=\mu^+\). Assume the functions \(\kappa\to\mu\) can be colored with \(\kappa\) colors so that same-color pairs agree on \(\kappa\) coordinates. Then every simple graph of chromatic number \(\kappa^+\) has a spanning subgraph of chromatic number \(\kappa\).

A sufficient input is a proper \(\kappa\)-complete ideal containing every small set (size below \(\kappa\)), with positive sets labeled in \(\kappa\) so like labels intersect positively. Color a function by a positive fiber's value and label. Completeness gives that fiber and \(\mu\kappa=\kappa\).

## Why it works

CHECKED. For each \(\beta<\kappa^+\) inject \(\beta\) into \(\kappa\) by \(e_\beta\). Recursively pick \(t_\beta(i)<\kappa\) avoiding the earlier \(t_\alpha(i)\) for \(e_\beta(\alpha)<i\). At most \(|i|<\kappa\) values are forbidden. For a proper host coloring \(c\), test \(i\) keeps precisely edges separated by \(t_{c(\cdot)}(i)\). Each has a \(\kappa\)-coloring. If every test admits a \(\mu\)-coloring \(h_i\), send \(v\) to \((h_i(v))_{i<\kappa}\). On each host edge these words differ beyond one ordinal, so composing with the input coloring contradicts \(\chi=\kappa^+\).

## Limits

The edge threshold depends on the edge. There is no induced or small witness guarantee. The successor step is needed to pack all failed tests into one alphabet. No forcing consistency proof or source Lean build was checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No visible route from cardinal separation to a quantitative trace estimate.
- Galvin interpolation under GCH (Erdős 739, 2026-12-26) · Open in the source. Try coloring just the word families realized by failed tests. GCH by itself gives no such coloring in this argument.
