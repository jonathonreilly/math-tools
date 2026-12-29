---
name: Replaying differences of merged local models
does: Update an aggregate at a branch by removing and adding a translated multiset of complete records.
use_when: A new local event can change the weight or destination of an already merged event.
kind: construction
field: Quantum error correction
status: conditional
checked: CHECKED by Codex for the conditional identity and a parity-merge failure mode
source: https://arxiv.org/pdf/2612.40740 §3, Differential Block Extraction, p. 4 and §4
found: 2026-12-26
---

## Statement

ARGUED in the paper with implementation tests. CHECKED conditional rule. For a finite alphabet of step types and boundary states, suppose the fully merged record multiset for a legal prefix and its extension by a given step have forms
$$M=H\uplus S_D B,\qquad M'=H\uplus S_D C.$$
Here $B,C$ are the corresponding canonical before and after boundary records, $S_D$ translates relative indices by the current count $D$ and leaves absolute labels intact, and $H$ is the unchanged part. Require a known next boundary state and index increment. Precompute multiset differences $R=B\setminus C$, $A=C\setminus B$ with weights included in record identity. Then replace $M$ by $(M\setminus S_D R)\uplus S_D A$, plus the prescribed index update. This is exact at arbitrary depth under the same hypothesis at each reachable transition.

## Why it works

CHECKED. Cancel the common multiset using coordinatewise minima. Translation must preserve record equality and distinctions. Induct on the prefix. For example, merging independent flips of the same detector with probabilities $p,q$ gives $p+q-2pq$ by odd parity. One must remove the old $p$ record and add the new record. A catalog indexed only by the latest instruction cannot do this if two histories give distinct $p$ for that key.

## Limits

ARGUED. The hard obligation is that all affected old records are determined by the boundary state. A repeat at a different depth is a test of this property, not a proof for every program. Update work is proportional to the edit and declaration counts with constant-time indexed operations and bounded record size. I did not test the compiler or learned decoder.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No direct use seen. Integrating out one layer can change the entire effective boundary law. Finite interaction range before elimination does not establish finite memory.
