---
name: Stopped variance transfer under a square tilt
does: Recovers a Poincaré bound from typical posterior gaps by testing bad paths under the squared observable.
use_when: Exceptional environments are exponentially rare but the slowest test can concentrate on them.
kind: decay-and-gaps
field: Stochastic localization
status: proved
checked: Codex checked the stopped density, variance integration and terminal absorption by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-spectral-gap-throughout-the-high-temperature-Sherrington-Kirkpatrick-phase-September-24-2026/main.pdf §2, posterior martingales through completion, inputs in §§5–8
found: 2026-12-22
---

## Statement

**PROVED** for the paper's heat bath. **CHECKED** transfer with explicit free constants. Let $X$ have full support on a finite set, $Y_t=t\,b(X)+W_t$ for a bounded vector $b$ and independent Brownian motion. Use posterior expectation $\mu_t$ in the observation filtration. Let nonnegative measurable quadratic forms $D_t$ annihilate constants with $E D_t(f)\le D_0(f)$ for deterministic $0\le t\le T$. Fix a stopping time $\tau\le T$ and bad event $A\in\mathcal F_\tau$ of probability $\le e^{-L}$, $L>0$, both independent of the test. Off $A$ require $\tau=T$ and $\operatorname{Var}_T f\le K D_T(f)$ for all $f$. Before stopping require
\[
 \|\operatorname{Cov}_t(f,b)\|^2\le C(\operatorname{Var}_t f+D_t(f)).
\]
Take $C,T,K>0$. For every $\mu_0$-centered $f$ with $\mu_0 f^2=1$ and $d=D_0(f)\le1$, change the input law by $f^2$, writing $E^f$ for the resulting experiment. Suppose
\[
 \tfrac12 E^f\int_0^\tau\left\|\frac{\mu_t(f^2 b)}{\mu_t f^2}-\mu_t b\right\|^2dt\le H.
\]
Put $v=e^{-CT}$ and $\eta=(H+\log 2)/L<v$. Then every centered unit test has $d\ge\min\{1,(v-\eta)/(K+1-v)\}$.

## Why it works

**CHECKED.** The posterior mean martingale has diffusion coefficient $\operatorname{Cov}_t(f,b)$. Thus $u(t)=E\operatorname{Var}_{t\wedge\tau} f$ obeys $u'\ge-C(u+d)$ and $u(T)\ge v-(1-v)d$. The density on the stopped observations is $N_\tau=\mu_\tau f^2$. Itô on $\log N$ identifies the displayed drift cost with stopped relative entropy. Binary contraction bounds $P^f(A)\le\eta$, so $E[1_A\operatorname{Var}_\tau f]\le E[1_A N_\tau]\le\eta$. Pay $Kd$ on good paths. In SK the drift divided by $\sqrt n$ is at most two, so its square is bounded by twice its length. This leaves a term linear in $D_t(f)/N_t$, whose denominator cancels under the tilted expectation.

## Limits

Ordinary bad-path probability alone is insufficient. A posterior obtained by observing one endpoint of an edge need not leave the edge reversible. The SK proof uses average contraction of single-site conditional variance. I did not verify all the adaptive root and residual estimates in §§5–7. With $K=2$ and $\eta\le v/4$ the bound gives at least $v/4$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open.** Observe a symmetric statistic of a stationary pair from a physical transfer step. Use the posterior endpoint marginal for variance and half the posterior squared difference for energy. Exchange symmetry gives exact average energy. Test first whether a slow invariant mode can concentrate the square tilt on bad observations. Then test multiplicity separately. See the trace test in coverage.md.
- **ARGUED · Spin glasses in a field (2026-12-22) · untested.** For the Almeida–Thouless stability problem, check the drift under square reweighting at a fixed positive distance from the putative instability line before attempting a gap argument.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Same outcome as for invariant-localization: the uniform order-$\beta$ budget for the whole force is false on the Wilson law. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Compared a proposed uniform order-β conditional score covariance budget with the one-link calculation in (120) of 2746. Outcome: FAILED as proposed, §1. At s of order 1/β the reported trace can have order β². That input was not rederived and says nothing by itself about overlap with a slow signal. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
