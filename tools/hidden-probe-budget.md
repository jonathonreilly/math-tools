---
name: Charging adaptive probes by an invisible mark
does: Convert rare hidden entry and delayed collision into a multiplicative gain in a transcript bound.
use_when: After revealing a whole reference run, the event that an explored region was entered through a special slot still has small probability.
kind: comparison
field: Local graph algorithms
status: proved
checked: Codex checked the conditioning and threshold optimization. The graph exposure construction was only partially checked.
source: https://arxiv.org/pdf/2612.37215 §4.3.3–4, Lemmas 4.5–4.7, PDF pp. 31–35
found: 2026-12-29
---

## Statement

PROVED accounting step, in general notation. Couple two adaptive experiments with at most $q$ probes. The full reference run determines counts $W_i$ of visits to regions, $\sum_i W_i\le bq$. Let $Z_i$ mark special entries, with $\Pr(Z_i=1\mid\text{full reference run})\le p$. Suppose the transcripts agree until a stop. Apart from exceptions of total probability at most $\rho$, stops occur only when a marked region reaches $t$ visits or by a hazard at a marked visit before $t$. Assume each such hazard has conditional probability at most $h(t)$ given the pre-hazard history including visit eligibility. For a finite or countable family of regions,
\[
 d_{\rm TV}\le \rho+bpq(1/t+h(t)).
\]
The reference run must be completed even after stopping the coupling.

## Why it works

CHECKED. The total expected marked work is at most $bpq$ by conditioning on the complete **reference** run. Markov at $t$ handles any heavily probed marked region. For the rest, sum the conditional hazards using the sequential filtration, without conditioning their probabilities on the future. In the paper $b=2$, $p=7/\Delta$ and the collision cost has order $(t+\ell)/\Delta$ for sparse external degree $\ell=o(\sqrt\Delta)$. Choosing $t=\lfloor\sqrt\Delta\rfloor$ gives order $q/\Delta^{3/2}$ apart from other stops and the finite-graph approximation.

## Limits

If probe allocation itself reveals the mark in the reference world, a marginal bound on the mark is insufficient. The paper uses random list positions and fresh matched labels to hide it. I did not verify the entire comparison with the finite input graph distributions.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for locating a rare winding contribution by local probes. First check whether conditioning on the full reference data leaves the proposed marks rare. A changed local plaquette law can reveal them immediately. The [flux example](flux-erasure.md) instead has an explicit independent reveal mask.
