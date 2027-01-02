---
name: Local agreement budget for shared exponential clocks
does: Compute the sharp worst loss against all third distributions for small prescribed agreement gains.
use_when: A correlated sampler is tuned at one pair but must protect both endpoints globally.
kind: comparison
field: Coupling and probability
status: proved
checked: CHECKED by Codex by deriving the three-draw penalty and the tight-price slope bound
source: https://hexagonmath.org/2612.09496v2 Theorem 1 p. 3, Lemma 3 p. 4, §§4–6 pp. 5–9
found: 2026-12-29
---

## Statement

PROVED. On a finite alphabet a common random seed gives draws \(S_p\sim p\) for every probability vector p. Write \(C_i(p,q)=\Pr(S_p=S_q=i)\), \(C=\sum_i C_i\). The benchmark minimizes \(E_i/p_i\) for the same independent unit exponential clocks across inputs, ignoring zero masses. Then \(J_i=(\sum_j\max(p_j/p_i,q_j/q_i))^{-1}\) for positive \(p_iq_i\), zero otherwise, and \(J=\sum J_i\).

Fix p,q. Ignore doubly zero labels, group by \(p_i/q_i\) allowing infinity. Let \(w_i\ge0\) be supported strictly between extreme levels, \(W=\sum w_i>0\), M the largest total w of one level. For \(A,B\ge0\), requiring \(C_i=J_i+tw_i\) on this pair and \(C(p,z)\ge J(p,z)-tA,\ C(q,z)\ge J(q,z)-tB\) for every z requires \(2M\le W+A+B\) for any \(t>0\). This suffices when \(0<tW<r(p,q)\) for some positive pair-dependent radius. Thus the least common loss is \(t(M-W/2)_+\) locally.

## Why it works

The third draw matches at most one endpoint on a disagreement. On agreements of label i it misses at least \((C_i-z_i)_+\) mass, costing twice that. Hence the sum of the two agreements is at most \(1+C(p,q)-2\sum(C_i-z_i)_+\). At a maximizing label level with representative a use z proportional to \(\max(p_i/p_a,q_i/q_a)\). CITED pivot identities give benchmark sum \(1+J(p,q)\) and \(z_i=J_i\) on the level.

For sufficiency perturb the clock joint table by \(tw_a(e_{aa}+e_{hl}-e_{ha}-e_{al})\) for each interior a, with h,l extreme labels. In the dual problem for adjoining z, tests price a weighted combination \(\theta,1-\theta\) of endpoint matches. A tight test losing on a forces the endpoint price ties at the clock vector \(\max(p,(p_a/q_a)q)\). Lemma 5 makes all negative moves share that ratio and all other levels pay \(m=\min(\theta,1-\theta)\). Loss per negative move is at most m. Thus the slope is at least \(m(W-2M+A+B)\) when any move loses. Finitely many price vertices and compactness absorb slack elsewhere. Draw the pair once and use a common uniform seed for all conditional third rows.

## Limits

No guarantee for pairs of third laws, nor a pair-independent radius. I checked the lower counting inequality and last slope implication, not every tight-test case or measurable-selection detail.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct gap use seen. A coupling of finite marginal draws need not preserve the joint conditional field. Test refinement by splitting a label into tied copies. It does not lower M.
