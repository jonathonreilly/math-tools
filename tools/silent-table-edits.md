---
name: Identifying causal tables by a common-state influence path
does: Characterize indistinguishable acyclic models by a sequence of experimentally silent table replacements.
use_when: Only downstream means are visible but each local output may be deterministically remapped.
kind: rigidity
field: Causal inference
status: proved
checked: CHECKED by Codex · checked acyclicity of the hybrids, the total variation test and the common-state induction
source: https://hexagonmath.org/2612.09594v1 · §§2–3, single-table equivalence and one-state path theorems
found: 2026-12-29
---

## Statement

PROVED. On finitely many labeled variables with finite alphabets of size at least two, specify a probability row at every full assignment for each variable. Draw an edge \(i\to j\) if changing \(i\) alone ever changes row \(j\), and assume acyclicity. Sample topologically, passing each sampled symbol through any deterministic self-map before downstream use. Observe expected values of a finite nonempty family of real readouts of the final state, for every profile of maps.

At \(j\) fix an assignment of all variables unreachable from \(j\) (reachability includes length zero). Its influence is the maximum absolute mean difference when forcing two values at \(j\) and varying all remaining maps and readouts. Two models give identical data iff replacing the first model's tables by the second's in reverse topological order of the first changes only zero-influence rows of the current model. Any such order works.

## Why it works

CHECKED. Unreplaced vertices are ancestral in the first model. No arrow enters them, so each hybrid is acyclic. Condition on their outputs. The downstream means are those of the second model with that set fixed, which agree with the first by the data. For a single table change, force its upstream situation and map symbols of positive signed difference to the maximizing output and the rest to the minimizing output. The mean difference equals influence times row total variation.

PROVED. Positive influence is equivalent to one extension of the situation where every edge on some path from \(j\) changes its target row under a single-coordinate alteration, and a readout is sensitive at the endpoint. For necessity fix the earliest remaining nonconstant map if the signal survives. Otherwise its two input rows differ and the common downstream response to fixing that map varies. Continue from this node with the original test coordinate fixed, then prepend the active edge. Reverse the argument using two-output remaps for sufficiency.

## Limits

Different states witnessing different edges do not suffice. Constants and arbitrary symbol remaps are essential. I did not check the later calibration and logit extensions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No immediate use. Periodic Wilson interactions do not provide a finite acyclic system with independently selectable local maps.
