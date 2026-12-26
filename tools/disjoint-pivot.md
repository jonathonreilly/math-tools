---
name: Exact transmission from a low-rank transfer error
does: Turn a linear map close to identity in rank into perfect coordinate transmissions while preserving terminal distance.
use_when: One can run a second copy but the locations of the errors are unknown.
kind: algebraic
field: Network coding
status: proved
checked: Reader checked elimination, coordinate losses and the path projection. Construction of the long-pair module not independently verified.
source: https://arxiv.org/pdf/2612.40124v1 §3, Lemma 3.1, pp. 4–5 and §8
found: 2026-12-26
---

## Statement

PROVED. A fixed finite causal linear computation over a field has R scalar input/output pairs, transfer \(T=I+H\) with rank H=h₀, and costs P single-scalar intersite transmissions, with free local linear operations and storage. Assume designated input and output locations in every pair are at undirected graph distance at least an integer L≥1. Allow copies of the network and private links. An exact batch for at least R−2h₀ of the original pairs has cost ≤2P+2h₀L and distance at least L.

## Why it works

CHECKED. Select disjoint row and column sets W,V of equal size h with \(C=T[W,V]\) invertible, extending until no disjoint row-column pair enlarges it. On the remaining indices U form
\(S=T[U,U]-T[U,V]C^{-1}T[W,U]\).
Any off-diagonal nonzero would enlarge the minor. Eliminating the same pivot in H gives \(h+\mathrm{rank}(S-I)\le h_0\), so at most h₀−h diagonal entries vanish. Use one copy on U. Route the W outputs to a hub on length-L paths and send their negative C-inverse transform to V in a second copy on length-L paths. Add outputs locally at identified corresponding U sinks, discard zeros and rescale. If h=0 use just the first copy. Paths via the hub pay at least L, and paths avoiding it project to walks in the original graph.

## Limits

Allows network enlargement. Small operator norm gives no rank guarantee. Rescaling a tiny diagonal entry is legitimate only in the stated exact model.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Deleting even one spectral coordinate could discard a low mode, and thermal weights require norm and multiplicity control.
