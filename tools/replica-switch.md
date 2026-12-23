---
name: Shared submeasure by switching a replica component
does: Turn an exchange on a large invariant event into a quantitative affinity estimate.
use_when: Two replicas have conditionally independent outputs and a local switch is available.
kind: comparison
field: Probability
status: proved
checked: Scan author checked the conditional midpoint implication
source: Hexagon 2612.05729v1 [Pei, Lemma 3 and the proof of (1), pp. 2–3](https://hexagonmath.org/pdf/2612.05729v1#page=2) [2026-12-22 L266–274](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L266-L274)
found: 2026-12-22
---

## Statement

For independent samples with output laws $p_x,p_{x'}$, let a measure-preserving involution on their joint space exchange outputs on an invariant event of probability $1-e(x,x')$. Write $\operatorname{Aff}(p,q)=\int\sqrt{dp\,dq}$ using a common dominating measure. Then $1-\operatorname{Aff}(p_x,p_{x'})^2\le e(x,x')$. Averaging independent starts conditional on a common short label gives $\eta_A=E[1-\operatorname{Aff}(p_x,p_{x'})^2]\le Ee$ in the [purity identity](label-purity.md).

## Why it works

The event supplies a shared submeasure of the original and swapped outputs. Its mass lower bounds affinity, which factorizes. In planar zero-field Ising with signed couplings, color by the product of replica signs and open jointly satisfied edges with probability $1-e^{-4\beta|J_e|}$. Opposite colors cancel energy. Flipping both copies on separated open components preserves weight. Closing a cut costs at most $4\beta\sum_{\rm cut}|J_e|$ in negative log probability.

## Limits

The planar sublinear information conclusion uses additional geometry. A small geometric cut is useless without invariance under the switch.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Unordered raw links can preserve gauge-frame information that decodes the pairing. Integrate interior gauges first and test a single two-replica bond. Even a logarithmically growing information bound misses the fixed budget.
