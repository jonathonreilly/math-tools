---
name: Thinned retirement of overlapping stars
does: Makes target survival predictable when each selection can serve several targets.
use_when: Groups must cover many items cheaply but greedy deletion destroys future selection rates.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: Codex derived the survival inequality by two-term inclusion-exclusion.
source: https://github.com/jrusakie/erdos-1159/blob/f7e329a5fd51341bcd0687097e6009bf3b8f4945/1159.pdf pp. 5–7, §§6–7 and Lemma 5
found: 2026-12-26
---

## Statement

**PROVED** (local compensation step). In a discrete adaptive process at time \(s\), at most one active group \(S\) is selected with probability \(w_S\Delta\) for each \(S\), total at most one. A good active target \(i\) has \(r_i=\sum_{S\ni i}w_S\ge1\). Retire each selected good target independently with probability \(1/r_i\), keeping all other targets active. Suppose the total rate of groups containing each pair of distinct good targets is at most \(\eta\). For \(k\) specified active good targets \(A\), the conditional multiplier in expectation of \(e^{ks}1_{\{A\ {\rm active}\}}\) after one step lies in
\[
 e^{k\Delta}[1-k\Delta,\ 1-k\Delta+\tbinom k2\eta\Delta].
\]

## Why it works

**CHECKED** Each retirement has probability exactly \(\Delta\). A pair costs at most \(\eta\Delta\). Apply the two Bonferroni bounds to their union. When \(k\Delta\le1\) the relative error is \(O(k^2\Delta(\eta+\Delta))\).

**PROVED** The paper selects stars of uncovered lines through a point, reweights by the exponential for the good spokes, and in statistics for one line omits that line from retirement tests. With \(L=\log q,\ \gamma=10^{-4}\), choose \(u=\max(1,\lfloor\gamma L/(1+s)\rfloor)\) up to \(s=\gamma L\). This keeps \(e^{su}\le q^\gamma\) even late in the process. Two spokes force the centre, making the pair rate small.

## Limits

Retirement differs from coverage. The lower bound \(r_i\ge1\) needs separate proof throughout. Weighted statistics need a further estimate of joint weight loss and retirement. I checked the survival step only.

## Tried on

- Erdős 1159 (2026-12-26) — PROVED use with decreasing group sizes, leaving a deterministic repair.
- Yang–Mills (2026-12-26) — ARGUED no clear use. Retiring an incidence does not remove its interaction from the Wilson action.
