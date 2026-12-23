---
name: Erasing a homology coordinate on a vertex star
does: Reduce the required surface for a drawing by switching a parity coordinate to a support with no independent pair.
use_when: Only disjoint edges are tested and deleting one vertex balances a cycle label.
kind: local-to-global
field: Topological graph theory
status: proved
checked: Codex checked the switching equations and deletion argument
source: https://hexagonmath.org/2612.05928v1 §1.2, Lemma 1.1 and §5.1, pp. 2–3 and 6–7
found: 2026-12-22
---

## Statement

PROVED. Take a finite simple graph drawn on the Klein bottle with even crossings between any two edges with disjoint endpoints. Record its two crosscap passage parities per edge in $\mathbb F_2^2$, with intersection pairing the ordinary dot product. If after deleting one vertex all cycle sums have a specified coordinate zero, the whole graph embeds in the projective plane. If both coordinates vanish on these cycles it is planar. The same conclusions hold without deletion. CITED inputs are the planar and projective-plane strong Hanani–Tutte theorems.

## Why it works

Cap the crosscaps and reconnect passages by diameters. Independent-edge crossing parities on the sphere are the label dot products. CHECKED. Add a vertex potential to every incident label. For each nonincident edge whose current label pairs oddly with the potential, pass a finger around that vertex. This changes exactly the required independent parities. Choose potentials by summing along a spanning forest after deletion. The balanced coordinate vanishes even on chords, since their fundamental cycles sum to zero. It is now supported on a single star and contributes to no independent dot product. Erase it. For a remaining bit route marked edges once through a new crosscap, canceling their odd intersection.

## Limits

Balance on a noncoordinate isotropic line is a different condition. Two separate stars can contain independent edges. I did not verify the entire two-paths case analysis in Appendices A–E. For gluing, the source supplies an opposite tripod and uses the freedom to match any three boundary points.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A center-flux pairing with tests on adjacent faces would detect the deleted star immediately.
