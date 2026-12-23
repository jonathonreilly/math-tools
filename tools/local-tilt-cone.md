---
name: "Clustering from relaxation of a bounded local tilt"
does: "Combine relaxation and finite propagation into a spatial covariance bound for one observable pair."
use_when: "A local forcing can be followed under synchronous noise more cheaply than arbitrary initial conditions."
kind: "decay-and-gaps"
field: "Constructive field theory"
status: "proved"
checked: "Scan author checked the stationary split and balanced the two exponents."
source: "Peroni and Weber, https://arxiv.org/pdf/2612.37339#page=12, Theorem 1.10(ii), equations (1.23)–(1.26), Lemma 4.11."
found: 2026-12-23
---

## Statement

Let $\mu$ be stationary for $P_t$. For real $|U|,|V|\le1$ separated by distance $R$, let $d\nu=(2+U)d\mu/\mu(2+U)$ and suppose $Q_t$ preserves $\nu$. For every $t\ge1$ assume $|\nu(Q_t-P_t)V|\le A e^{vt-bR}$ and $|\nu P_t V-\mu V|\le B e^{-\rho t}$, with $v\ge0$, $b,\rho>0$. For $R\ge(v+\rho)/b$,
$$|\operatorname{Cov}_\mu(U,V)|\le3(A+B)\exp[-b\rho R/(v+\rho)].$$
This is the abstract implication used in the scalar proof, with the optimizing time chosen here.

## Why it works

The covariance equals $\mu(2+U)(\nu V-\mu V)$. Insert $\nu Q_t V=\nu V$ and subtract $\nu P_t V$. Balance the two costs at $t=bR/(v+\rho)$. Initially $D(\nu\Vert\mu)\le\log3$, so entropy decay at twice the required rate suffices by Pinsker.

## Limits

$R$ must be measured in physical units for a physical rate. A statement for a mass gap also needs reflection positivity and totality or detection. Uniformity of the exponent across the tests is essential.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open. Tilt a bounded gauge-invariant local reading. Test the spatial influence after one physical unit of auxiliary time. An update rule propagating at cutoff-divergent speed without matching relaxation loses the physical exponent.
