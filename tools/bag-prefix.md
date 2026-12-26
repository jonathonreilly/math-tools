---
name: Saturating only unmatched sends in a prefix automaton
does: Recognizes extendible partial message charts by finite states despite unbounded unordered buffers.
use_when: The tested schedule has immediate matched pairs but the completing schedule is unrestricted.
kind: logic
field: Concurrency theory
status: proved
checked: Codex · Checked both completion directions and why saturation never needs a decrement. No mechanization replay.
source: https://arxiv.org/abs/2612.39775 §5.2 Definitions 5.2–3 and Lemma 5.5, pp. 26–28
found: 2026-12-26
---

## Statement

**PROVED.** Take finitely many finite-state processes over finitely many typed sends and receives (sender, recipient, symbol) and silent transitions. Receives consume any pending send of the same type. Acceptance requires all local states final and permits leftover messages. A chart remembers each local order and the matching, and a prefix is downward closed for these orders and send-before-receive, with the restricted matching. Restrict input words to schedules in which each receive consumes the immediately preceding send. The sublanguage whose chart is a prefix of an accepted chart is effectively regular, even though completion can use arbitrary bag schedules.

## Why it works

**CHECKED.** In the product control graph attach one counter per type. From the set of all final tuples with arbitrary counters compute the backward reachability basis. **CITED** backward coverability and Dickson's lemma apply since adding messages never disables a move. A prefix extends exactly when some local run tuple and its unmatched counts dominate a basis vector at that tuple. Indeed append the omitted events of a witnessing chart in their old order, or conversely match each new consumption to any available send.

Let $K$ be the largest basis coordinate (zero if empty). In a finite automaton guess at each send either an immediate pair, requiring the matching receive next, or an unmatched send, incrementing its counter capped at $K$. Simulate local states, keep a pending-pair flag, and accept at a basis hit with no pending pair. Only unmatched counts are stored, so they never decrease during the scan.

## Limits

No cap on the actual completing run. Requiring empty final buffers destroys upward closure. A general scheduler need not allow the chart completion in the prescribed order. The larger decidability theorem also takes a complement of the global type as input.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed for direct flux bookkeeping.** Extra unmatched flux can violate exact cancellation at a vertex, so feasibility is not upward closed.
