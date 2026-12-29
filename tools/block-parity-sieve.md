---
name: Deleting a distance shell by block parity witnesses
does: Turn two row sums into an exact reduction of the logical distance search and a filter on code designs.
use_when: A binary code has two coordinate blocks and the expensive outer search shell has odd weight.
kind: computation-to-proof
field: Quantum error correction
status: proved
checked: Codex checked the parity implications and the block exchange on generators.
source: https://hexagonmath.org/2612.06581v4 §§1–3 double-half theorem and algebraic sieve
found: 2026-12-26
---

## Statement

PROVED. Let $H_XH_Z^t=0$ over $\mathbb F_2$ with two coordinate blocks. Seek $x\in\ker H_Z\setminus\mathrm{row}(H_X)$. If both block indicators are sums of rows of $H_Z$, every candidate has even weight in each block. For an integer $m\ge0$, excluding candidates of weight at most $2m+1$ is equivalent to excluding those of weight at most $2m$ with the two even constraints. This also gives a lower bound $2m+2$ on both logical distances if a weight-preserving permutation interchanges the two check spaces.

## Why it works

CHECKED. Take dot products with the two sums. To screen designs, solve the two transposed systems before distance optimization and save the row witnesses. For abelian group checks with X rows $(h-A,h-B)$ in support notation and Z rows $(h+B,h+A)$, block swap and negation send row $h$ to row $-h$. This last symmetry is CITED as prior work.

## Limits

Even check weights alone say nothing about membership of the indicators. The excluded stabilizer space still matters. This proves a pruning rule only. The reported infeasibility searches, code distances and circuit data were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. Even boundary constraints on half-integer flux do not force even counts in arbitrary blocks. A closed plaquette surface crossing a block in one plaquette already defeats that partition.
