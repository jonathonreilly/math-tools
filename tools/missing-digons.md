---
name: Isolated missing digons detect every retraction
does: Reduce a global endomorphism obstruction in a nearly complete digraph to one local fold.
use_when: Pairs missing both arcs are rare although single absent arcs need not be isolated.
kind: rigidity
field: Random digraphs
status: proved
checked: Codex checked the deterministic implication both ways and the three collision counts.
source: https://arxiv.org/pdf/2612.40602#page=10 §3.7, Lemmas 3.5–3.6, pp. 10–11
found: 2026-12-26
---

## Statement

**PROVED.** Let \(D\) be a finite loopless digraph and \(B\) its loopless arc complement. A digon in \(B\) is a pair missing both directions in \(D\). Assume digons are vertex-disjoint, no \(B\)-arc joins distinct digons, and the endpoints of each digon have no common third neighbor in the undirected shadow of \(B\). Then \(D\) admits a proper retraction (an idempotent endomorphism with smaller image) exactly when one digon has an endpoint incident to no other \(B\)-arc. This also detects any noninjective endomorphism since a power of a finite self-map is idempotent.

## Why it works

**CHECKED.** Fold the other endpoint onto the clean one. Conversely a moved \(x\) and its fixed image \(y\) must miss both arcs to avoid a loop. Every moved vertex lies in such a pair. Any further missing arc at \(y\) must therefore involve a fixed third vertex, and preservation forces the same absence at \(x\). This violates the last assumption.

For independent missing arcs of probability \(q\) the expected counts of the three violations are respectively \(O(n^3q^4),O(n^4q^5),O(n^3q^4)\), from four or five prescribed absences on three or four vertices. Thus \(nq\le(\log n)^4\) suffices asymptotically. The expected number of witnesses is \({n\choose2}q^2(2u-u^2)\), \(u=(1-q)^{2(n-2)}\), counting a clean pair once.

## Limits

The reduction does not exclude nonidentity automorphisms. It need not capture simultaneous folds among interacting digons. I checked the first moment, not the higher factorial moments of the Poisson limit.

## Tried on

- Yang–Mills (2026-12-26) — No use seen. Gauge redundancy is a continuous group action by invertible maps. The missing-pair argument depends on noninjective identifications.
