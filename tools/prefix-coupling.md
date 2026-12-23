---
name: Simultaneously maximal transcript prefixes
does: Couple two transcripts so every first-disagreement probability matches the corresponding total variation.
use_when: A downstream channel may use only the time left after an upstream difference.
kind: comparison
field: Information theory
status: proved
checked: Dec 18 scan tested a hidden end-to-end bit
source: 2612.28000v1 [Jonathan Scarlett, Theorem 1 and Lemmas 2–3](https://arxiv.org/html/2612.28000v1) [2026-12-18 L265–273](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L265-L273)
found: 2026-12-18
---

## Statement

For two laws on finite strings of equal length there is one coupling with $P(T\le n)=\|P_{\le n}-Q_{\le n}\|_{\rm TV}$ at every prefix length, $T$ the first difference. In a causal tandem of identical positive-capacity discrete memoryless channels sending a fair bit, optimal error $e_m(n)$ after $n$ uses and $m$ hops gives $F_m(n)=1-2e_m(n)$ satisfying $F_{r+s}(n)\le\sum_{i\le n}\Delta F_r(i)F_s(n-i)$.

## Why it works

Match common mass on full strings then successively shorter prefixes. Preserve previous matches. Conditional on the first mismatch, downstream discrimination has only the remaining uses.

## Limits

A fresh downstream experiment is essential. The optimal asymptotic time per hop at fixed error in $(0,1/2)$ is $\sup_m(2/m)\sum_{n\ge0}e_m(n)$ under that channel model.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed for binned shells alone. $(Z,U,Z)$ with independent fair bits has independent adjacent pairs and identical endpoints.
