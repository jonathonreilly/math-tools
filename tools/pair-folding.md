---
name: Random pair identification with a linear cleanup
does: Reduce the vertex count of a sparse graph while controlling loops and parallel collisions in its simple quotient.
use_when: A recursive call costs per vertex and a separate reservoir can reconnect different members of a contracted pair.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex by counting both disjoint pairing patterns and testing the external-degree assumption.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-linear-cycle-and-edge-decomposition-of-every-graph-September-24-2026/main.pdf §6, pair folding and batch resolution
found: 2026-12-26
---

## Statement

**PROVED.** In a finite simple graph \(J\), let disjoint vertex sets \(X_i\) have \(m_i=|X_i|\ge\max(8,a^2)\), \(a\ge1\). Every member of their union has degree at most \(a\), and **every** vertex has at most \(a\) neighbours in each \(X_i\). Within each \(X_i\) one can pair all but \(m_i\bmod2\) vertices and discard at most \(2\sum_i m_i\) edges in total so that identifying pairs gives a simple graph. Its order is \(|V(J)|-\sum_i\lfloor m_i/2\rfloor\), keeping isolates. Each quotient edge has one original representative.

## Why it works

Pair independently and uniformly, adding one dummy on odd sets. One prescribed pair costs at most \(1/(m_i-1)\), two disjoint pairs at most \(1/((m_i-1)(m_i-3))\). Count loops and unordered collisions. With \(d_i(v)=|N(v)\cap X_i|\), loops and collisions sharing an endpoint contribute at most
\[
 \sum_i\frac{am_i/2+\sum_v\binom{d_i(v)}2}{m_i-1}
 \le\sum_i 4a^2/7.
\]
For four distinct endpoints inside one set there are two possible pairings, costing at most \(a^2m_i^2/[4(m_i-1)(m_i-3)]\le16a^2/35\). Between two sets only one pairing works. With \(e_{ij}\) edges between sets the contribution is at most \((32/49)\sum_{i<j}e_{ij}^2/(m_i m_j)\).

**CHECKED.** Use \(e_{ij}\le am_j,\ \sum_{j\ne i}e_{ij}\le am_i\) and divide by two after summing over \(i\). The three constants sum to \(332/245<2\). Deleting all but one of \(s\) parallel copies costs at most \(\binom s2\).

## Limits

Pairing the large side of \(K_{m,a}\) for even \(m\ge a^2,\ a>4\) costs \(am/2\), defeating the result without the outside degree cap. Lifting a quotient cycle requires additional paths, for example [team routing](team-routing.md). I did not check all multiscale batch bounds.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Graph simplification discards interactions and changes plaquette incidence. A linear count of deletions can still grow with the lattice volume.
- **ARGUED — Hajós's conjecture, untested.** Check parity and the cost of restoring all discarded edges before using the smaller quotient for an Eulerian induction.
