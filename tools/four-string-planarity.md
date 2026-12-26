---
name: Four-string test for rooted curve arrangements
does: Certifies spherical realizability for arbitrary word length by finite automaton closure.
use_when: Pair rotations and triple encounter comparisons are determined by finite memory.
kind: local-to-global
field: Topological combinatorics
status: proved
checked: Codex — checked the cycle basis and finite-state reduction, no replay of the specific table
source: https://hexagonmath.org/2612.08337v1 §§2–5, four-label lemma and closure
found: 2026-12-26
---

## Statement

PROVED reduction using a CITED four-label criterion also proved in §2. For each word length with at least four distinct words over a fixed finite ordered alphabet, index paths by all those words. Prescribe their cyclic order at a common root by lexicographic order, one distinct four-valent meeting per unordered pair, and private terminal leaves. A fixed synchronous finite automaton on sorted pairs prescribes cyclic order of incoming and outgoing ends there. Another on sorted triples compares the two meetings on each of the three paths. Rules must ignore all other labels.

All lengths admit these diagrams on an oriented sphere exactly if the following finite test passes. Read columns of four words in parallel. Track prefix order and equalities, the six pair states and four triple states. From the empty state close under every letter column preserving weak order, even after reaching distinct words. At every reachable strictly sorted state require transitive comparisons on each path and seven cycles of the dart permutation that crosses an edge then takes the next end in cyclic order. Cutting away a disc at the root gives grounded plane arcs.

## Why it works

CHECKED. Any comparison triangle uses four labels. Thickening the resulting graph and capping gives Euler characteristic \(1-\binom m2+F\) on \(m\) labels and \(F\) faces. The cycles going out to a meeting along one label and back on the other form a mod-two basis before capping. In any nonempty sum choose the last selected meeting on a used path. Its entering edge survives. The cycles still span after capping. Two such cycles use at most four labels, so their intersection vanishes by perturbing in the planar restriction. Nondegeneracy forces genus zero. Conversely sphere embeddings restrict. Induction on prefix length proves reachability.

## Limits

A length cutoff inferred from examples would be unsafe. I did not replay or formalize the paper’s particular automata for hypercube contacts. The criterion requires one meeting per pair.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Local four-loop consistency does not supply an intersection pairing detecting the transfer spectrum. A finite abstraction would first need proof that every scale extension preserves its states.
