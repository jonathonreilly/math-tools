---
name: Realizing reciprocal Boolean histories by a cyclic graph lift
does: Convert balanced counts of local histories into a simple graph realizing all updates at once.
use_when: One needs to wire symmetric gates on undirected degree-three graphs without corrupting the reverse signal.
kind: construction
field: Discrete dynamics
status: proved
checked: Codex checked the lift including loops and derived a three-copy version by hand. Gadget tables were not run.
source: https://arxiv.org/pdf/2612.36516v1 §5 p. 7 and Appendix A.1–A.2 pp. 12–14, Lemma A.1
found: 2026-12-28
---

## Statement

PROVED. A vertex label specifies its bit at each time and for every allowed input. Give a finite list of stars with positive integer multiplicities. Each specifies one label, a multiset of private neighbour labels and possibly an external port history, with total degree three. For a symmetric synchronous ternary Boolean rule require the specified next bit to equal the local update at every time for every input, including the rest transitions. Count private stubs by ordered label pair. Opposite counts must agree for unequal labels, and each diagonal count must be even. There is then an undirected multigraph with these histories and a simple private realization after multiplying all counts and port widths by eight. Connectedness is not promised.

## Why it works

Pair reciprocal stubs and pair like stubs internally. A loop uses two stubs. For \(u<v\), replace parallel edge number \(j\) starting at zero by \(u_i v_{i+j}\) for every cyclic sheet \(i\). Replace a loop by the cycle on its copies. Copy histories without shifts in time. Each clone sees exactly the old multiset. CHECKED even three sheets suffice here. There are at most three parallel edges, their shifts stay distinct modulo three, and a loop becomes a triangle with two distinct neighbours. The same proof works at degree at most three.

## Limits

External stubs still need compatible matching. Check both ends at every time and keep the graph simple in the external wiring. Balance by single-time bit frequencies would allow a different wiring at each time.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Trajectory matching enforces local compatibility but gives no measure or spectral control.
