---
name: Reachable-state cuts with a live-wire credit
does: Replace a comparator prefix by a smaller one and recover an extra gate for every lost live position.
use_when: Each new intermediate state is realizable, even though there is no common substitution of input wires.
kind: counting
field: Comparator networks
status: proved
checked: CHECKED by Codex by tracking the live-position difference through both possible comparator outputs.
source: https://github.com/LeeMarshall1113/ai-math-results/blob/5f6ca518c9f6c6747fef93ed766ecdb41a6db4a8/results/yao-selection-networks/README.md and https://zenodo.org/records/25642118/files/yao-alln.pdf §§3–5, Lemmas 3.1–3.2, §8
found: 2026-12-26
---

## Statement

PROVED. Let a fixed binary comparator network \(N\) on \(n\) wires send all weight-\(t\) vectors to one fixed output, \(1\le t\le n'\le n\). A gate places AND and OR on its two outputs in either fixed order. Static renaming is free. Cut after \(P\) gates with reachable set \(A\). Run a prefix of \(P'\) gates on \(n'\) wires and embed its weight-\(t\) output states into the old positions by one fixed injection and zero padding, obtaining \(B\subseteq A\). Let \(V(S)\) count coordinates equal to one somewhere on \(S\). There is an \(n'\)-wire selector with at most
\[
 |N|-(P+V(A))+(P'+V(B))
\]
gates.

## Why it works

CHECKED. Propagate both sets through the same suffix. Inclusion persists and the difference of live counts ends at zero. A comparator loses one live position precisely if both columns are live but never simultaneously one. Whenever the difference drops, the old AND dies and the new AND is therefore dead too. The new set did not lose a live position, so some new input column was already zero. This gate is just fixed routing, even if a vacancy changes position. There must be at least \(V(A)-V(B)\) such drops. Simulate with a moving map of physical wires to nonvacant positions.

## Limits

The witness old input may depend on the entire new input. The wiring cannot. For three ones two disjoint tests each requiring two ones cannot both fire. That extra fact drives the source recurrence \(G(n)\ge G(n-d)+2d+1\), \(1\le d<\lfloor n/2\rfloor\), and does not generalize to four. No computer search was replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No evident use for positive weighted traces, where set inclusion loses multiplicities.
- Exact four-largest selection (2026-12-26) · Open in §8. To test the proposed \(3n-10\) size, seek a prefix saving \(3d\). Reject a forest reduction as soon as four ones keep its purportedly dead AND live.
