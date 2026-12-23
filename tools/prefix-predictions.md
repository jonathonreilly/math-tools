---
name: Roundwise prediction with a moving exceptional set
does: Turn conditionally accurate partial answers into a success bound for adaptive classical or quantum search.
use_when: An instance can be revealed in stages and the next queries are chosen before fresh information arrives.
kind: bound
field: Query complexity
status: proved
checked: Codex by hand, checked the conditional order and retained the parallel query improvement
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000168-unique-sink-query-lower-bound/tex/bound.tex#L9-L39 (Predictions to algorithms. Prediction schedule in prediction.tex lines 71–110)
found: 2026-12-22
---

## Statement

PROVED in the note's instance model. Let a random instance determine a bit-string oracle on a finite set and a unique target $v_*$. At round $d$ let a simulated oracle depend only on instance data released through $d$. Given any positive-probability past through $d-1$, for each fixed query $v$ assume the probability that the simulated answer differs from the true one or $v=v_*$ is at most $\delta$. Require this through round $R+1$. A randomized algorithm with at most $Q$ queries in $R$ rounds succeeds with probability at most $(Q+1)\delta$. For unitary algorithms with fixed parallel XOR query counts $q_d$ and instance-independent interleaving unitaries the bound is
$$\big(1+2\sum_{d=1}^R\sqrt{q_d}\big)^2\delta\le(1+2Q)^2\delta.$$
The first quantum bound retains the unsimplified step in the proof.

## Why it works

CHECKED. Use simulated histories, querying the final answer once more classically. Each choice is made from the past and independent coins, so expectation and a union bound suffice. For quantum queries the mean squared norm of pre-query amplitude at any bad address in round $d$ is at most $q_d\delta$ by summing basis probabilities conditional on that past. Replacing this parallel call costs at most twice its square root in root-mean-square state distance. Telescope using simulated prefixes and actual suffixes. The completely simulated state's success projection has root-mean-square norm at most $\sqrt\delta$ by the last round.

## Limits

Marginal accuracy without conditioning is insufficient. In the source, nested smaller orientations supply predictions. At least $4hk$ persistent bits spread across $k$ random blocks and retain $h$ disagreements per block except with probability at most $k e^{-h/4}$. I did not check every recursion parameter.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for a reveal argument on labels. A per-prefix estimate for a fixed future probe could survive adaptive selection. Kill if it only holds before conditioning or if the number of probes grows faster than the available error decays.
- Randomized query complexity of unique-sink search (2026-12-22) — PROVED use. The paper also bounds its examples from above by repeated target jumps, limiting this construction.
