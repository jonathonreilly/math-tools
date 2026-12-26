---
name: Hiding logical entanglement from unions of lines
does: Place a quantum code so arbitrary joint measurements along a bounded number of lines cannot distinguish two different entanglement spectra.
use_when: The measurement restriction is geometric and many independent copies are allowed.
kind: counterexample
field: Quantum information
status: proved
checked: Codex checked intersections, erasure distance, tensor restriction and adaptivity
source: https://arxiv.org/pdf/2612.40278v1 Theorem A p. 2 and Supplementary Note 1 p. 15
found: 2026-12-26
---

## Statement

PROVED · For any integer \(k\ge1\), there are two pure states of a square lattice of qubits and a bipartition for which the states have different entanglement, yet their reductions on every union of at most \(k\) straight lines coincide. The indistinguishability persists under arbitrary joint measurements per allowed union with classical adaptation across fresh copies.

## Why it works

CITED · Concatenate the five-qubit distance-three code to depth \(r=1+\lfloor\log_3(2k)\rfloor\), giving \(5^r\) sites per logical qubit and distance \(3^r\). Put each block at integer points of a translated parabola in a separate cell, with unused spins fixed. CHECKED · Every line meets at most two of those sites, so \(2k<3^r\). Erasure correction makes each observable on that portion a scalar after compression to the code. Expand a joint observable as a sum of tensor products across cells. It too compresses to a scalar. A logical product and a logical Bell pair across two cells have different Schmidt weights since encoding is isometric on each side. Identical conditional laws induct on the transcript.

## Limits

Cells may be widely separated. This is neither a low-depth preparation claim nor a statement about coherent access to different lines on one copy. I did not reproduce the paper's hardware analysis.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Worked as inspiration for the separate cycle-closure test. Hide a mode of a transfer kernel by making its first two conditional moments the same on every permitted slice observation. Reject any extension to Wilson without a locality check. The constructed transfer is spatially nonlocal.
