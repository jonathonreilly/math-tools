---
name: Entropy factorization from two-site log odds
does: Turns a subcritical matrix of worst conditional odds into a weighted entropy inequality for arbitrary blocks.
use_when: Finite strictly positive spin laws allow arbitrary common tilts of conditional distributions.
kind: concentration
field: Probability and statistical mechanics
status: proved
checked: CHECKED the relative-entropy identity and the direct Wilson cross ratios by hand.
source: https://arxiv.org/abs/2612.46366 · H. Guo and C. Pan, Theorem 6.1, Lemma 6.2 and (6.3).
found: 2027-01-01
---

## Statement

**PROVED.** Let $\mu>0$ on a finite product. Let $\Delta_{ij}$ be the supremum of the absolute log odds ratio on a two-site table at fixed exterior, over the exterior and both pairs of values. Set $R_{ij}=\tanh(\Delta_{ij}/4)$ off diagonal, $R_{ii}=0$. If $\rho=\lambda_{\max}(R)<1$, then for all nonnegative weights and $f\ge0$,
$$
 (1-\rho)\min_i\sum_{A\ni i}\alpha_A\ \operatorname{Ent}_\mu(f)
 \le\sum_A\alpha_A[\operatorname{Ent}_\mu(f)-\operatorname{Ent}_\mu(P_A f)],
$$
where $P_A$ averages given the complement and entropy is $\mu(f\log f)-\mu(f)\log\mu(f)$. The same bound holds under pinning.

## Why it works

**PROVED.** For $d_i=\operatorname{osc}_i\log f$, a single-site average at $j$ sets $d_j$ to zero and adds at most $R_{ij}d_j$ to $d_i$. Integrate log expectations under common power tilts. Tilting cancels from the oscillation of the log odds, which bounds total variation by $\tanh(\Delta/4)$. Choose $v>0$, $Rv\le av$, $\rho<a<1$. Sweep a block to convergence, charging inside oscillations at weight $av_i$, outside at $v_i$. With $T=\sum\alpha_A$ and $\gamma$ minimum coverage, iterate $g\propto\exp(\sum\alpha_A\log(P_A f)/\lambda)$ with $\lambda>T-(1-a)\gamma$ on positive densities. The weighted oscillation contracts while $\sum\alpha_A H(P_Af)-\lambda H(f)$ increases by $\sum\alpha_A D(P_Ag\|P_Af)+\lambda D(f\|g)$. The limit is one. Send the two parameters to their boundaries.

## Limits

**CHECKED.** For $\mu(x,y)=(1+\rho xy)/4$ on two signs, testing $1+\epsilon(x+y)$ to second order forces the stated constant. The different signed-influence theorem for pairwise models cannot be used for general many-body interactions.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Failed at bare weak coupling.** On four-dimensional periods at least four, fixing all other links to identity and varying a pair from a face through $\pm I$ gives $\Delta=4\beta$. The formal row sum is $18\tanh\beta$. The finite theorem cannot cover the continuum of link values directly. For discrete observations test a single submatrix of worst tilted odds before pursuing a full inequality.
