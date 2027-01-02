---
name: A complete rectangle or a transversal induced path
does: Extract a large all-one submatrix or an induced seven-vertex path from seven dense groups.
use_when: Four independent groups face three others with few missing cross edges at each vertex.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked pool sizes and the bipartite-complement permutation
source: https://arxiv.org/pdf/2612.35545v1 §7 Lemma 7.1, p. 16
found: 2026-12-26
---

## Statement

PROVED. Take four nonempty groups $X_i$ and three $Y_j$ of occurrences, with disjoint vertex supports across groups. Distinct same-side groups are anticomplete. Each occurrence misses at most $1/100$ of each opposite group. In polynomial time find a complete pair across some two opposite groups keeping at least a tenth of each by occurrence count, or an induced $P_7$ taking one from each and ending on the four-group side at both ends.

## Why it works

CHECKED. Work in the bipartite complement. Start with candidates $X_1$ and full unused pools. Grow a subset of the current candidates until it sees a tenth of some unused opposite group in its pool. Each opposite pool sees at most $11/100$ at first crossing. Take the hit portion of one successful group as new candidates and remove neighbours of the grown subset from all still unused pools. Six steps leave at least $34/100$ in each surviving pool. On failure, the current candidates and an untouched portion in an opposite pool give the rectangle. On success choose backwards along the hit edges. Deletions exclude chords. In the original graph the complement path indexed $1,\ldots,7$ has path order $3,6,1,4,7,2,5$.

## Limits

Average density does not ensure the bounded overshoot. The seven-vertex complement permutation is special. I did not check the entire matrix selection used before applying the lemma.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use identified. Pairwise contact density does not force the required same-side noninteraction.
