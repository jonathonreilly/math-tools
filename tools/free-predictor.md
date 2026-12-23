---
name: Shared predictor through deletion and contraction
does: Keep between-sector variance in a down-up gap estimate.
use_when: A prediction minimizing error after a split depends on the sector.
kind: decay-and-gaps
field: Matroid theory
status: proved
checked: Dec 18 scan checked the opposite-means example
source: 2612.28979v1 [Heng Guo and Giorgos Mousa, Theorem 1.1, section 4 and (4.12)–(4.13)](https://arxiv.org/html/2612.28979v1) [2026-12-18 L248–254](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L248-L254)
found: 2026-12-18
---

## Statement

On the bases containing no broken circuit of a loopless ordered matroid of rank $r\ge2$ with at least two such bases, delete one uniform element and choose a uniform admissible completion. The spectral gap is at least $2/[r^2(r-1)]$. A broken circuit deletes the least element of a circuit.

## Why it works

Split by hyperplanes at the least element. Carry a common down-step predictor and auxiliary centering function through both children. The loss correction $b\omega^2-2a\omega$ for mass $b$, first moment $a$, adds before minimization.

## Limits

For two unit masses with opposite means one and minus one, separate minimum corrections sum to $-2$ while the joint minimum is zero.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Keep one exterior-link predictor in all sectors. A bound vanishing on opposite sector constants misses the global gap.
