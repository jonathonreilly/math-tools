---
name: Two-lag residual and directional Schur bound
does: Use two lags and a bound on omitted modes to certify a full operator bound.
use_when: A stationary observed process may forget part of the state after the first step.
kind: decay-and-gaps
field: Spectral theory
status: conditional
checked: Scan author checked directional comparison, singular Gram case and hidden spectator
source: 2612.30552 [Shabir, Gunara and Faizal, Proposition 3.1](https://arxiv.org/pdf/2612.30552#page=10) 2612.30552 [Lemma G.31](https://arxiv.org/pdf/2612.30552#page=183) 2612.30552 [conditional Theorem 4.3](https://arxiv.org/pdf/2612.30552#page=22) 2612.30552 [Hypothesis 4.2](https://arxiv.org/pdf/2612.30552#page=19) [2026-12-21 L41–69](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L41-L69)
found: 2026-12-21
---

## Statement

On the vacuum complement let $K=e^{-\tau H}$, $\tau>0,H\ge0$. For isometry $J$ let $P=JJ^*,Q=I-P,A=J^*KJ,R=J^*K^2J-A^2$. If $QKQ\le dQ$ with $0\le d<q<1$ and $R\le(q-d)(qI-A)$, then $K\le qI$. For a finite generating map $V$, $G=V^*V,M_i=V^*K^iV$, test $M_2-M_1G^\dagger M_1\le(q-d)(qG-M_1)$ on coefficients and bound the actual complement of the list.

## Why it works

$R=(QKJ)^*(QKJ)$ prices just the directions used by the cross term. Complete the square with slack $q-d$. $VG^\dagger V^*$ is the range projection even for dependent lists.

## Limits

A slow independent spectator can give $R=0$. An exact history intertwiner makes the image reducing, still leaving the smaller of the retained and discarded edges. A finite thermal trace is a different law.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. An observed $M_1>qG$ direction rules out the target. Alternatively exhaust a dense physical family with a common bound. The paper assumes trajectory, terminal margin and complement control. Surviving nonvacuum weight and physical units still need identification.
