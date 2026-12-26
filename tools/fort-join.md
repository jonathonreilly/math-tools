---
name: Fault budgets under a graph join
does: Convert robustness under sensor deletion to neighborhood multiplicities and shift the exact optimum by adjoining universal vertices.
use_when: Monitoring starts by domination and then propagates along unique remaining neighbors.
kind: local-to-global
field: Graph optimization
status: proved
checked: CHECKED by hand here, stalled-set converse, join reduction and an isolated-vertex counterexample.
source: https://arxiv.org/pdf/2612.39908 §§2–4, Propositions 2.1 and 3.1, Lemmas 3.7 and 4.1, Corollary 3.8
found: 2026-12-26
---

## Statement

**PROVED.** In a finite nonempty simple graph mark the closed neighborhood of a sensor set \(S\), then repeatedly let a marked vertex mark its only unmarked neighbor. Let \(\gamma_k\) minimize \(|S|\) subject to success after deleting any at most \(k\) sensors, \(k\ge0\), with infinity for infeasibility. A fort is a nonempty vertex set \(F\) such that no outside vertex has exactly one neighbor in it. The condition is
\[
 |S\cap N[F]|\ge k+1\quad\text{for every fort}.
\]
In the join of two nonempty graphs \(A,B\), require \(|S|\ge k+1\) and, for each fort \(F\) of \(A\) of size at least two, \(|S\cap N_A[F]|+|S\cap B|\ge k+1\), and symmetrically. In particular if \(H\) has no isolates then \(\gamma_k(H\vee K_k)=\gamma_0(H)+k\).

## Why it works

**CITED** Smith–Hicks for zero faults. **CHECKED.** A stalled unmarked remainder is a fort, and an initially untouched fort cannot be entered. Delete all its hits to witness failure. A mixed fort in a join sees the entire graph. One confined to a side survives exactly if every opposite vertex sees at least two members. A universal vertex hits every constraint and can replace any selected sensor. Force the \(k\) added vertices into an optimum in this way. Every original fort survives and needs one original hit. Conversely add all \(k\) to a zero-fault optimum.

## Limits

**CHECKED.** On two isolated vertices the zero-fault cost is two. Adjoin a universal vertex. The two leaves suffice for one fault since either leaf alone propagates through the center. The formula would give three. I did not verify the full sparse-graph algorithm.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** A stalled deterministic marking rule supplies no quantitative error after repeated conditional integration.
