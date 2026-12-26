---
name: Tiling by the first block over a smaller alphabet
does: Cover an insensitive word set by disjoint variable subspaces with an explicit uncovered fraction.
use_when: An alphabet collapses onto a smaller one and membership is constant on the collapse fibers.
kind: local-to-global
field: Ramsey theory
status: proved
checked: Codex by hand, residual section invariance, first-block loss and missing-point count
source: https://arxiv.org/pdf/2612.40705v1, Observation 2.2 and Lemmas 3.3–4.3, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED. Let Π=Σ∪{α} with Σ finite nonempty and α new. Fix a∈Σ. Let D⊆Πⁿ be invariant under replacing any occurrences of α by a or conversely. A k-space consists of the substitutions in a word containing k distinct variable symbols, all occurring, substituted independently and consistently. For k,m,ℓ≥1 with ℓm≤n let η be the largest density in Σ^m containing no k-space. There are disjoint Π k-spaces in D leaving at most
$$\eta+(1-(|\Sigma|/|\Pi|)^m)^\ell$$
of the ambient cube uncovered in D. If the maximal line-free density on Σ tends to zero, then for any fixed k and positive error one can tile all but that error in the whole large cube respecting simultaneously one such D_a for every a, each tile wholly in or wholly out of every D_a.

## Why it works

CHECKED. Process disjoint length-m blocks in order, only for prefixes having no earlier Σ-block. For each fixed outside word, pack a maximal disjoint collection in the residual Σ-section. Enlarge each tile's variable alphabet. Collapsing α back to a proves containment and preserves disjointness. Use identical choices for identical sections. Suffixes with equal collapse then lose the same tiles, preserving the next step's invariance. The classes of first Σ-block are disjoint. Loss ≤η on each such class adds to ≤η overall. Words with none cost the geometric remainder.

PROVED. Observation 2.1 promotes small line-free density to small k-space-free density. Tile set and complement, then refine inside larger tiles since collapse commutes with variable substitution. A line-free set disjoint from the intersection of the D_a has density ≤δ(1−density of intersection)+error, δ the k-cube line-free maximum. In §4 substitute one block per variable, with α replaced by that variable. Holding all but one variable block fixed, membership for old letters is insensitive and the α-section is line-free and misses the intersection. Averaging charges completed old lines to the deficit of that section.

## Limits

A maximal packing alone need not preserve suffix invariance. Cost can be enormous when m grows. The marked Lean proofs were not run here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Independent blocks have a geometric first-hit law. Gauge-conditioned blocks need a uniform conditional hit bound and exact substitution invariance. Untested.
