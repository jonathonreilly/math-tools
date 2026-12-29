---
name: Certifying an entire attraction basin from an energy budget
does: Convert a quadratic flip cost and a margin separation into one-step recovery of every recoverable cue at one common feedback.
use_when: The hitting time is unbounded and a bound on the number of wrong coordinates is needed uniformly along successful trajectories.
kind: rigidity
field: Discrete dynamical systems
status: proved
checked: CHECKED by Codex by hand for the deterministic criterion extracted from the proof.
source: https://doi.org/10.5281/zenodo.25657229 main paper pp. 2–3 and 5–6, Thm 2, (16)–(20)
found: 2026-12-26
---

## Statement

PROVED in the random model, CHECKED deterministic sufficient form. Let real symmetric \(A=B-\alpha I\) have zero diagonal with \(B\succeq0,\alpha\ge0\). On sign vectors flip simultaneously exactly the i with \(s_i(As)_i<-b\), for one constant \(b\ge d\ge0\). Target is all plus, required to be fixed. Write \(\lambda=A{\bf1},\ b_*=\max(d,-\min_i\lambda_i)>\alpha,\ K=\{i:\lambda_i>b_*\}\),
\(R=\sum_i(\lambda_i+2\alpha-b_*+1)_+\), \(J=\max_{i\ne j}|A_{ij}|\) (at least two sites). If \(\min_i|\lambda_i-b_*|>\Delta>0\) and \(2RJ<\Delta/2\), the union over b of successful error sets is the power set of K. One choice \(b=b_*+\Delta/2\) corrects all these cues in one step.

## Why it works

CHECKED. Each flip contributes more than \(2(b-\alpha)\) to the increase of \(s^TBs/2\), since the quadratic remainder is nonnegative. From any state on a successful path with k errors v (indicator vector), at least k flips remain. Thus \((b_*-\alpha)k\le v^TB{\bf1}-v^TBv\), so adding k after rearranging gives \(k\le R\). At every later step each field differs from its target value by at most \(2RJ\). A wrong site must somewhere exceed b and therefore belongs to K by separation. Conversely \(|K|\le R\), so at the indicated common b every wrong site flips and every correct one stays.

## Limits

Ties hold. A directional rule using previous fields can behave differently. PROVED in the paper for iid unbiased patterns at positive finite limiting load by opposite-row sum/difference anti-concentration and extreme-value estimates. I did not verify the limiting law, interval arithmetic or supplement simulations.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. The Wilson transfer step has neither deterministic sign updates nor a monotone quadratic flip budget.
