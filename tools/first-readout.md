---
name: First destructive readout bound
does: A cap on primitive outcomes gives a diamond-distance obstruction even after arbitrary adaptive postprocessing.
use_when: The original unknown system can only be routed whole or measured destructively.
kind: counterexample
field: Quantum information
status: proved
checked: Conditional state domination and the untouched branch by Codex (hand check)
source: https://hexagonmath.org/2612.05799v1 §6.1, Lemma 10, pp. 12–13
found: 2026-12-22
---

## Statement

PROVED. On indivisible $d$-level wires, $d\ge2$, allow arbitrary ancillary preparations independent of the input, whole-wire routing, discarding, randomization, and adaptive destructive POVMs with at most $k$ outcomes each on any register. For any simulated channel $\Lambda$ from one wire to one wire and traceless unitary $U$,
$$\tfrac12\|\Lambda-\mathrm{Ad}_U\|_\diamond\ge1-k/d^2.$$
The bound persists in closure. Once the input has been consumed, even unrestricted subsequent quantum channels are allowed.

## Why it works

CHECKED. Feed half a normalized maximally entangled pair. Condition on the history before first consumption. Summing the $r$ postmeasurement reference-memory substates $X_j$ gives $I/d\otimes\Sigma$, since forgetting a destructive test discards its inputs. Each $X_j$ is thus dominated by that product. Apply branch channel $T_j$ and test the ideal Choi projector. Each contribution is at most $1/d^2$. Discard costs one outcome. Returning the untouched input gives overlap $|\mathrm{Tr}U/d|^2=0$. Average histories and use the projector as trace-distance witness.

## Limits

A nondestructive operation coupling the unknown input coherently to memory breaks the product sum. The estimate alone does not prove sufficiency at $k=d^2$.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. This counts classical outcomes and does not estimate transfer eigenvalues.
- Restricted teleportation (2026-12-22) — PROVED use. The obstruction concerns primitive labels even if the final transcript has arbitrary length.
