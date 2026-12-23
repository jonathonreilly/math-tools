---
name: Equal-mass steering by an auxiliary flag
does: Equal-weight k-label steering yields arbitrary probabilities without an extra outcome.
use_when: The source can be enlarged by an independent pure pair and all pure sources are tested.
kind: construction
field: Quantum foundations
status: proved
checked: Positivity, mass and substitution identity by Codex (hand check)
source: https://hexagonmath.org/2612.05799v1 §3.1, Lemma 3, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED. In a finite-dimensional convex operational theory write $u$ for the normalization functional. Assume product pure states are pure, measurements can be composed, labels merged and normalized conditional states prepared. Suppose for every pure source $\psi_{XB}$ every decomposition of its marginal $\rho$ into $k\ge2$ positive pieces of mass $1/k$ is obtainable by measuring $B$. Require an auxiliary pure $\Gamma_{ZF}$ with marginal $\sigma=y+z$ for positive pieces, $u(y)=\delta\in(0,1/k)$, and a physical effect $a$ with $a(z)=0<a(y)$. Then every decomposition into at most $k$ pieces can be steered on the original source. The same holds in closure under continuous substitutions.

## Why it works

CHECKED. Pad desired pieces $x_i$ by zeros and put $h_i=(1/k-\delta u(x_i))/(1-\delta)$. These are probabilities. Steer $v_i=x_i\otimes y+h_i\rho\otimes z$ on the product source. They sum to $\rho\otimes\sigma$ and each has mass $1/k$. Feed $(a\otimes{\rm id})\Gamma/a(\sigma)$ into the auxiliary measurement port. Then $(\mathrm{id}\otimes a)v_i/a(\sigma)=x_i$. This fixes the input in advance and costs no label.

## Limits

The paper obtains the auxiliary state from density of purifiable marginals and distinguishability. Testing only one selected extension does not guarantee the enlarged test. I did not check every classification input.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. There is no operational steering hypothesis on Wilson boundary states.
