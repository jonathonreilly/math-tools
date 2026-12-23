---
name: Paired pin variance under Bernoulli revelation
does: Bound total information cost by integrated prediction variance for one added report.
use_when: Observations on two exchangeable rows are conditionally independent replicas.
kind: bound
field: Conditional probability
status: proved
checked: 2511 W8–W13 rederived at fixed mesh and checked a four-row example
source: [Methods L338–373](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L338-L373), [Methods L390–396](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L390-L396) and [check C81–87](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L81-L87)
found: 2026-12-19
---

## Statement

Let $X,Y$ be iid conditional on $M$. On each row use independent report channels $f_e(v|x)$ with densities in $[c,C]$, $c>0$, relative to probability references. For mask $S$ set $H(S)=\int m(u)\log(k(u,u)/m(u)^2)du$ for one-row and paired report densities $m,k$. Pin both reports to $u$ and let $B_e=\int\mathrm{Var}_{u,u}(E_{u,u}[f_e(v|Y)|M])dv$. For Bernoulli-$p$ masks $E H(S_p)\le c^{-1}\sum_e\int_0^p E_{S_\theta^{-e}} E_{u\sim m}B_e\,d\theta$, where the other sites are sampled at $\theta$.

## Why it works

The new diagonal $Q(v,v)$ exceeds its marginal square $q(v)^2$ by the variance integrand. Completing KL against $\sqrt{Q}/\int\sqrt Q$ bounds the increment by $2\log\int\sqrt Q\le B_e/c$. Differentiate the finite mask average.

## Limits

The bridge tilt for old likelihood $w(M)$ is $w^2/Ew^2$, while one observed row tilts by $w/Ew$. Draw old values from the one-row marginal. These laws cannot be interchanged.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Quarter-period bridges require $4\mid b$. On $3n^3$ links test $b^3$ times the average integrated variance at one fixed signal as refinement precedes volume. The density estimate remains missing.
