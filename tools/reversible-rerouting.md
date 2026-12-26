---
name: Reversible paths through unconstrained configurations
does: Randomizes marked order without biasing a uniform constrained ensemble even when intermediate states leave it.
use_when: A desired permutation of segments can be built from many reversible local switches.
kind: comparison
field: Probability and combinatorics
status: proved
checked: Codex — checked the reverse-path law, abort rule and acceptance loss
source: https://hexagonmath.org/2612.08319v1 §5, rearrangement lemma
found: 2026-12-26
---

## Statement

PROVED construction, finite form. Start uniformly on a finite allowed set of tables, each with a label order \(\beta\) from a fixed finite set. Pick a target order \(\pi\) uniformly and independently. For each pair prescribe a path of at most \(k\) right transpositions between the orders, reversing the path for the reversed pair. At a step let \(Y\) count possible elementary switches for the required transposition. Admit only those with a designated inverse switch, including multiplicities, and let \(Y'\) count candidates for the reverse at the new table. Require that completed paths end in the allowed set with order \(\pi\). Intermediate tables can belong to a larger set.

Give each admitted switch probability \(1/\max(\mu,Y,Y')\), with fixed \(\mu>0\). On unused probability abort and return the **original** table. The final table is uniform. If every attempted step reachable from a good start has all candidates reversible and \(Y,Y'\in[\mu-e,\mu+e]\) with \(0\le e<\mu\), its abort probability is at most \(2ke/(\mu+e)\).

## Why it works

CHECKED. Step masses sum to at most one. A completed trajectory and its reverse have the same target probability and same product of denominators. Their paired contributions give a symmetric kernel, and aborts add only diagonal entries. The success probability per step is at least \((\mu-e)/(\mu+e)\). No intermediate stationarity is needed.

PROVED application. In a binary shift permutation flip one feedback bit at two contexts differing in the first input bit to exchange two marked tails. Restrict cuts to short prefixes. Counts of conjugate pairs between original strips control the counts even after rearrangement. In the single-cycle law the target orders are cycles, though the transpositions may split a cycle temporarily.

## Limits

Preserving the marginal does not make the target independent of the final table. I did not verify the uniform contact estimates or the functional limit theorem. A nonuniform target ensemble needs weighted path balance.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Try exchanging replica connections through a sequence with matched endpoint Boltzmann weights. Reject if reversing a completed path changes weight by an uncontrolled interface factor. Uniform counting alone is insufficient.
