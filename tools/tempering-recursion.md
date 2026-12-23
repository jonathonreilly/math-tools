---
name: Replica-exchange gap recursion
does: Propagate a hot-chain gap using three partition values per temperature step.
use_when: Tempering uses neighboring Metropolis swaps and cold components have poor gaps.
kind: decay-and-gaps
field: Markov processes
status: proved
checked: none
source: [arXiv 2612.04551](https://arxiv.org/abs/2612.04551) §2.1 and Thm 2.2, [2026-12-04 L20–23](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-04-luna.md#L20-L23)
found: 2026-12-04
---

## Statement

Finite-state version. For $V\ge0$ and positive reference masses let $Z(b)=\sum_x\mu_x e^{-bV(x)}$. Run independent continuous-time reversible chains for the normalized Gibbs laws at $0<b_1\le\cdots\le b_k$, proposing each neighboring swap at rate $a>0$ with product-law Metropolis acceptance. If $g_j$ is the first $j$ replicas' gap capped at one and $h_j$ the single component gap capped at one, $g_j\ge\min(g_{j-1},r g_{j-1}+(1-r)h_j)$ for $j\ge2$. With $v=b_{j-1},w=b_j$, take $A=Z(v)/Z(w),B=Z(2w-v)/Z(w)$ and $r=(\sqrt A-\sqrt{A+B-2})^2/(1+2/a+A)$.

## Why it works

Split variance at the newest replica. Swapping its fluctuation into the previous block incurs a density mismatch measured by the second exponential moment at $2w-v$.

## Limits

The crude product $h_1\prod r$ loses a factor at most $(2+2/a)^{-1}$ per step even with equal temperatures.

## Tried on

- Yang–Mills mass gap (2026-12-04): Open. Dec 4–5 scans require uniform overlap and a separate comparison to the physical transfer spectrum. A fast sampler alone fails that test.
