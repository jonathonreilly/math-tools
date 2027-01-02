---
name: Weight-scaled exclusion in infinite mixtures
does: Turn infinitely many repulsive constraints into positive-probability conditioning at every finite scale.
use_when: Pair exclusions destroy an infinite product unless small weights pay proportionally smaller volumes.
kind: construction
field: Bayesian nonparametrics
status: proved
checked: Codex rederived the second-moment bound and positivity for arbitrary finite scale.
source: https://arxiv.org/pdf/2612.35899v1 §2.3 Eq. (9), Thms. 1–2 and App. A, pp. 16–17
found: 2026-12-26
---

## Statement

PROVED. Fix $d\ge1,\alpha,\kappa,\rho>0$. Independently draw iid locations $X_i$ of density at most $M$ on $\mathbb R^d$, iid $v_i\sim\mathrm{Beta}(1,\alpha)$, and iid pair variables $\xi_{ij}\ge0$ with finite $d$-th moment and $\Pr(\xi<t)>0$ for every $t>0$. Write $w_i=v_i\prod_{h<i}(1-v_h)$. For any norm whose unit ball has volume $V$, require
$$
\|X_i-X_j\|>\rho\xi_{ij}(w_iw_j)^{\kappa/d}\quad(i<j).
$$
The joint event has positive probability. Its failure probability is at most
$$
\tfrac12 MV\rho^d E\xi^d\, E v_1^{2\kappa}/(1-\sqrt{\alpha/(\alpha+2\kappa)})^2.
$$
Setting radii to zero for pairs involving tiny weights preserves both conclusions.

## Why it works

CHECKED. The difference density is bounded by $M$. Sum the small-ball probabilities and use $\|\sum w_i^\kappa\|_2\le\sum\|w_i^\kappa\|_2$, a geometric series. Even if the displayed bound exceeds one, conditioning on weights and positions leaves a finite sum of conditional violation probabilities almost surely. Every factor of the conditional success product is positive, and its tail logarithm is bounded below by minus twice the tail sum. This second use of summability is essential.

## Limits

Independent unscaled radii positive with positive probability fail already on disjoint iid pairs. Conditional independence is used only for the product argument. No scale-uniform lower bound is implied. The posterior expansion in Thm. 3 was not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested for a multiscale exceptional-set construction. First sum the actual fourth powers of forbidden radii weighted by pair counts. A fixed positive bill per scale or loss of conditional independence stops this proof. Shrinking radii by fiat would change the measure.
