---
name: Random-order sampling from pinned point-to-set information
does: Turn conditional boundary-information decay into a per-site relative entropy guarantee.
use_when: Local predictions use only previously revealed neighbors.
kind: local-to-global
field: Probability
status: proved
checked: none
source: [arXiv 2612.06473](https://arxiv.org/abs/2612.06473) (1.4) and Prop 1.1, [2026-12-07 L36–42](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-07-luna.md#L36-L42)
found: 2026-12-07
---

## Statement

For laws $\mu_N$ on graphs with $N$ vertices and common finite alphabet, let $B_i$ be the radius $\ell-1$ ball. Include each site in $S$ independently with probability $t$, independently of $X\sim\mu_N$. Assume for every $t\in[0,1]$ the supremum over $N$ of $N^{-1}\sum_i I(X_i;X_{B_i^c}\mid S,X_{S\cap B_i})$ tends to zero as $\ell\to\infty$. In uniform random order $\sigma$, sample each site from its true conditional given earlier sites in $B_i$, defining $Q_\sigma$. Then $\lim_{\ell\to\infty}\limsup_N E_\sigma D(\mu_N\|Q_\sigma)/N=0$.

## Why it works

Give sites independent uniform clocks. Condition on the target time $t$ and use the KL chain rule. Earlier distant sites cost at most full exterior information divided by $1-t$ to undo pinning the target. Cap this by log alphabet size and integrate.

## Limits

Small entropy per site allows substantial total error. Tree limits additionally require a graph model and moment control.

## Tried on

- Yang–Mills mass gap (2026-12-07): Open. Test all pin densities on the interacting law. A sparse random tree does not model four-dimensional continuous links.
