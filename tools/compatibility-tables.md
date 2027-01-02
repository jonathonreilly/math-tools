---
name: Scheduling forcing names by compatibility classes
does: Preassigns tests for every eventual hereditary predicate without enumerating names of an unfinished forcing.
use_when: A long forcing must anticipate its own generic objects and has a persistent restriction operation.
kind: logic
field: Set theory
status: proved
checked: Codex checked the compatibility argument, table count and both forcing directions.
source: https://github.com/jrusakie/erdos-1176/blob/c2c87bbb45b11f3fe9b1222f989adfe6713e39c4/1176.pdf p. 6, Lemmas 10–11 and p. 2, Lemma 3
found: 2026-12-26
---

## Statement

**PROVED** (isolated form). Put \(W=\omega_1,\lambda=2^{2^{\aleph_1}}, K=2^\lambda\) as initial ordinal. Suppose a fixed universe of at most \(K\) preconditions with countable supports in \(K\) has a key in a fixed set \(I\) of size at most \(\lambda\). Given any schedule of predicates \(N_a(r,u,v)\) one obtains a forcing \(P\) among them with the following properties.

- Equal keys of legal conditions imply compatibility. Conditions supported below \(a\) form \(P_a\).
- Order-preserving restriction to \(a\) weakens a condition, fixes \(P_a\), and every strengthening of the restriction lifts to a strengthening with that restriction.
- A bit recorded at stage \(a\) on \((u,v)\in W^2\) persists and entails, below the restriction in \(P_a\), impossibility (0) or density (1) of \(N_a\).

Then a schedule exists such that for **every** relation \(Z\) on preconditions and pairs persistent under strengthening, there is a stage where every recorded bit entails the corresponding impossibility or density of \(Z\) in the final forcing.

## Why it works

**CHECKED** List every partial table \(I\times W^2\to{\rm Pre}\) cofinally often. There are at most \((K+1)^\lambda=K\). Let the local predicate accept extensions of any entry for the pair. After \(P\) is defined choose one legal positive witness per nonempty key/pair cell. Its table occurs above all chosen supports since \({\rm cf}(2^\lambda)>\lambda\) (König, CITED). A positive extension under bit zero could be amalgamated with its cell witness and restricted, contradicting zero. For bit one, strengthen the restriction below a witness and lift. Persistence gives positivity.

**PROVED** To build keys, inject stages into subsets of a \(\lambda\)-set. A countable list of tests separates every pair in one support. Store the list, common ladder data and columns indexed by membership patterns. Equal keys agree on overlap. Union is legal here by persistence of earlier tests.

## Limits

The lemma identifies the meaning of any recorded bit. Recording enough bits and preserving chromatic number are separate. I did not replay the model construction or the paper's Lean files.

## Tried on

- Erdős 1176 (2026-12-26) — PROVED negative consistency construction with a separate ladder argument. The positive consistency theorem is CITED and also discussed in §8.
- Yang–Mills (2026-12-26) — ARGUED no use. Compatibility of conditions does not give quantitative control of selected measures.
