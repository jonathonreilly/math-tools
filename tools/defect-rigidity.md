---
name: Rigid bipartitions under bounded colouring defect
does: Extracts a high-girth gadget whose only low-defect binary colourings are proper.
use_when: An odd cycle alone does not force high monochromatic degree.
kind: rigidity
field: Extremal graph theory
status: proved
checked: Codex checked the smaller-side charge and the equivalence between a deviation cut and monochromatic edges.
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/defect.pdf p. 4, Lemma 5 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** For integers \(d\ge0,g\ge3\) there is a finite bipartite graph \(F\) of girth at least \(g\) containing an edge such that every two-colouring in which each vertex has at most \(d\) same-colour neighbours agrees with the bipartition up to interchange. It can be extracted from any \(n\)-vertex bipartite graph of that girth with more than \(dn\log_2 n\) edges.

## Why it works

**CHECKED** Split a current part whenever its induced graph has a nontrivial cut with crossing degree at most \(d\) at every vertex. Delete crossing edges, charging each to its smaller-side endpoint. A vertex pays at most \(d\) per charge round and its current part then at least halves. Some terminal part retains an edge. Relative to a fixed bipartition, mark all vertices whose colour is flipped. Exactly the crossing edges of the marked cut are monochromatic. Terminality excludes a nontrivial cut of this kind.

**PROVED** To obtain the input, take two classes of size \(m\) with independent edge probability \(m^{-1+1/(2g)}\). Expected edges are \(m^{1+1/(2g)}\), while the expected number of cycles shorter than \(g\) is \(O_g(\sqrt m)\) by counting ordered vertex strings. Delete one edge per surviving short cycle.

## Limits

This guarantees local crossing degree somewhere, not an isoperimetric constant. The extraction can discard most vertices. No claim about degree-bounded input.

## Tried on

- Erdős 62 (2026-12-26) — PROVED a three-chromatic common graph defeating defect \(d\) by putting these gadgets on an odd cycle. Forcing two-colour failure still allows proper three-colouring.
- Yang–Mills (2026-12-26) — ARGUED no direct use. The desired operator inequality needs quantitative weight across cuts, while one high crossing degree allows bottlenecks of arbitrarily small relative size.
