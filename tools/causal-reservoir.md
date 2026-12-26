---
name: Reservoir sampling along causal derivative chains
does: Evaluate a triangular event-response recursion in conditional expectation with one retained perturbation per particle.
use_when: Perturbations generate later events through a shared field and storing every counterfactual is prohibitive.
kind: computation-to-proof
field: Stochastic simulation
status: proved
checked: Reader checked survival probabilities and factorization on repeated-particle chains
source: https://arxiv.org/pdf/2612.40844 §§4.1–4.2, equations (6)–(8) and Proposition 1, pp. 9–13
found: 2026-12-26
---

## Statement

PROVED for the linear-response model. Condition on a finite discrete-time simulation with fixed candidate Bernoulli events $e=(i,t)$, at most one per particle per time. All candidate decisions, fields and readings are fixed independently of the reservoir random numbers and of the differentiation direction. With events held fixed, suppose the target derivative is
$$G=G_0+\sum_e u_e D_e,\quad
D_e=a_e+\sum_{\tau>t_e}\left(c_{e\tau}+\sum_{f:t_f\ge\tau}b_{e\tau f}D_f\right).$$
Here $u_e$ is a probability derivative, $a_e$ the change in the particle's own reading, and $c,b$ the direct output and later probability responses to its changed deposit at $\tau$. Coefficients are fixed given the run. Keep one candidate per particle. Replace it at its $q$th candidate with probability $1/q$, using fresh independent draws. Read each reservoir **before** inserting that step's candidates.

Multiply every outgoing term indexed by $(e,\tau)$ by $Q_i(\tau)1_{\{e\text{ held at }\tau\}}$, where $Q_i$ counts candidates strictly before $\tau$. Apply the same factor to $a_e$ at a terminal read after all insertions. Expand the resulting recursion. Its expectation over reservoirs equals $G$.

## Why it works

CHECKED. Survival from candidate $q$ through count $Q$ has probability $q^{-1}\prod_{k=q+1}^Q(1-1/k)=1/Q$. Within a chain a factor reads random draws in $[t_e,\tau)$ and the next candidate starts at or after $\tau$. Thus even revisiting a particle uses disjoint draws. Products have expectation one without independence across chains.

In reverse mode follow the inverted event with the same future random numbers and realized fields. Sign the phantom-minus-real deposit by $1-2b_e$ for sampled bit $b_e$. Insert the weighted detached deposit times $p_e-\mathrm{stopgrad}(p_e)$ before computing the shared field, and the analogous reading at the terminal output. Values are unchanged. Differentiating probabilities through these insertions expands the chains.

## Limits

The mean-field bracket itself is approximate and tested numerically, with finite-population bias possible. Same-step feedback after inserting fresh candidates invalidates the independence proof. No variance guarantee. I did not replay either simulation.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Possible diagnostic for differentiating a stochastic blocking algorithm. A single two-event example with nonlinear feedback tests the model error. No rigorous Wilson bound follows from the sampled derivative.
