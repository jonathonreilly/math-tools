---
name: Monitoring by accumulated gain and entry risk
does: Bound unilateral deviations from a profile using on-path variances and the chance of entering bad histories.
use_when: An alarm can be observed publicly but the responsible player and the stopping time are unknown.
kind: concentration
field: Stochastic games
status: proved
checked: Codex checked the joint error inequality, hazard accounting and timing of the last increment.
source: https://arxiv.org/abs/2612.40161 §3 pp. 7–9, Lemmas 1–2 and Appendix A pp. 18–19
found: 2026-12-26
---

## Statement

PROVED. On a finitely branching public tree with $n$ players, nodes are fixed chance draws or simultaneous finite actions with independent behavioral randomization. Infinite branches have Borel payoffs $f_i\in[0,1]$. Fix a profile $\sigma$, including at null histories. Let $Y_i$ be continuation expectation and $m_i=\inf_{\sigma_{-i}}\sup_{\tau_i}E f_i$ in each subgame. At history $h$ let $E_d$ mean one action $d$ of $i$ against current opponents, or the chance law at chance nodes. Set
\[
r_i(h,d)=E_dY_i(ha)-Y_i(h),\qquad S_i(h)=\max_d E_d m_i(ha)-Y_i(h).
\]
For $\gamma\ge0$ call a history bad if some $S_i>\gamma$. Suppose the root is good. Under compliance let $p$ be the chance of ever hitting bad, $V_i=E\sum_t r_i(H_t,d_{it})^2$. For $a,c>0$ put $R=p+\sum_i V_i/a^2+np/c$. The infimum over profiles of the largest unilateral expected gain at the root is at most $a+c+\gamma+R+2\sqrt R$.

## Why it works

PROVED. Stop on bad histories, off-support actions, departure from the prefix tree of a high-probability compact set of payoff convergence, or some player's cumulative $r_i$ or cumulative conditional chance of bad entry reaching $a$ or $c$. The gain sums are martingales. Each hazard sum through first entry has expectation $p$. When a deviator personally triggers a threshold, freeze $Y_i$ **before** the step and use $S_i$ to pay for punishment. Otherwise include the step, charging bad successors to the hazard sum.

CHECKED attribution (CITED finite argument adapted in Appendix A). For first-stop prefixes $s$ and independent plans of deviators $i,j$, $Q_i(s)Q_j(s)=P(s)Q_{ij}(s)$ by factorization. With prior weights $\alpha_i$, the mass outside the largest $\alpha_i Q_i(s)$ squared is at most the sum of ordered cross products. Summing by Cauchy–Schwarz gives error at most the square root of the alarm probability. Finite minimax, rounding the most probable label and diagonal extraction cost a factor two.

## Limits

Joint error, not error conditional on alarm. Compact-set and punishment slack vanish in the infimum. No subgame perfection. I did not replay the author's Lean project or check the price-merger induction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen for the pressure estimate. The two-deviator identity fails for general correlated hidden causes. A transfer would require an explicit product law on public histories.
