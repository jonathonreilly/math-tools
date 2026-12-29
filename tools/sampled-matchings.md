---
name: Weighted arrays to induced matchings
does: Extract many linear-size induced matchings from scattered, nonuniform labeled mass.
use_when: Endpoint tests isolate a unique label but a label can recur at a vertex.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by recomputing trimming and maximal matching losses
source: https://hexagonmath.org/2612.09559v1 pp. 14–15, Proposition 3.5
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\pi,\nu\) be probabilities on finite \(X,Y\). Each label \(l\in\Lambda\) in a finite set has a nonnegative array \(q_l\) with total mass at least \(\beta>0\), marginals bounded by \(D\pi,D\nu\), \(D>0\), and \(q_l(x,y)\le K\pi(x)\nu(y)\), \(K\ge1\). Give each endpoint a set of labels so that \(q_l(x,y)>0\) implies the endpoint sets intersect exactly in \(\{l\}\). With \(m=\lceil K\rceil\) and \(f=\beta^2/[16(D+D^2)]\), some bipartite graph with \(m\) vertices on each side has its edges partitioned into at least \(f|\Lambda|/2\) induced matchings of size at least \(fm/2\).

## Why it works

**CHECKED.** Draw two independent iid lists of length \(m\). Use \(w_l=q_l/(m\pi\nu)\) at sampled pairs, zero off the support. Weights are at most one. Each row sum conditional on its endpoint has mean \(\le D\) and second moment \(\le D+D^2\), likewise columns. Delete rows and columns above \(R=4(D+D^2)/\beta\) separately per label. Expected retained mass is at least \(m\beta-2m(D+D^2)/R=m\beta/2\). Divide by \(2R\) to lower-bound maximal matching size since every selected edge covers at most that much mass. The bound lies in \([0,m]\) and has expectation at least \(fm\). Averaging over labels leaves the required number on one common sample. A cross edge joining endpoints of two matching edges would have to have that same label, impossible in the chosen matching.

## Limits

Vertices are sample positions, so repeated underlying values are harmless. Both marginal bounds and the product domination matter. I did not verify the scale-filling argument of §4.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Strictly positive Wilson boundary kernels lack disjoint color supports.
- **ARGUED** Ruzsa–Szemerédi graph problem (2026-12-28) — try constructing fractional arrays first. Reject if \(D/\beta\) diverges so the resulting matching density goes to zero. Untested.
