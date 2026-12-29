---
name: Choosing sitewise entropy costs by an observation schedule
does: Turn a diagonal covariance majorant and local conditional entropies into a nonlinear global entropy bound.
use_when: A few highly susceptible sites make one worst-case update frequency ineffective.
kind: decay-and-gaps
field: Ising Glauber dynamics
status: proved
checked: CHECKED by Codex (integrating the late-time schedule and optimizing the auxiliary penalty).
source: https://hexagonmath.org/2612.07485v1 Time bounds for a fixed model, sitewise entropy theorem and observation schedule in A sitewise entropy inequality
found: 2026-12-27
---

## Statement

PROVED. Take a finite loopless graph, parallel edges counted separately, degree at most fixed $\Delta\ge3$, with zero-field Ising law $\mu(\sigma)\propto\exp\sum_{ij}J_{ij}\sigma_i\sigma_j$ on signs and $0\le\tanh J_e\le1/(\Delta-1)$ per edge. Let $C$ be the spin covariance. For any positive diagonal $\operatorname{diag}(w)\succeq C$, law $\nu$ and single-site conditional resampling kernel $P_i$ of $\mu$, put $A_i=D(\nu\|\mu)-D(\nu P_i\|\mu)$ with relative entropy $D$. Then
$$D(\nu\|\mu)\le C_\Delta\sum_i\min(w_i A_i,A_i^{2/3}).$$
For example the row sums of $C$ work by nonnegative correlations and $2xy\le x^2+y^2$.

## Why it works

PROVED. Reveal independent sites with time-dependent probabilities $q_i$ and average entropy remaining after observation. Smooth $1/w_i$ plus auxiliary $g_i\in[0,1]$ along nonreversing walks. A path estimate transfers entropy to the first observed site. At small $q_i$ the logarithmic growth rate is $1-O(q_i^\eta)$ with $\eta>0$. The integrated loss $\int_0^a O(q^{\eta-1})dq$ is finite. A fixed slowdown would change the exponent.

CHECKED final step. For remaining entropy $F(t)$, the paper obtains $-(tF)' \lesssim\sum_{t\ge T_i}(1-q_i) A_i$, $tF\to0$, with $1-q_i=\beta(T_i/t)^2$ there and $T_i\lesssim (1/w_i+g_i)^{-1}$. Integration costs $\beta T_i$ per site. The initial comparison adds $O(\sum g_i^2)$. Use zero $g_i$ on the linear branch and $\min(1,A_i^{1/3})$ elsewhere. Single-site conditional probabilities have a uniform floor, so bounded $A_i$ absorbs truncation.

## Limits

CITED field covariance comparison. The observation speed estimate, smoothing and matching lower constructions were not independently checked. The constant depends on degree. This controls an auxiliary Markov chain.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, failed as a direct inference. Rescaling sampler clocks changes mixing and leaves physical transfer unchanged. A block version would first need a conditional covariance comparison and then a separate bridge to spatial trace purity.
