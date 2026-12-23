---
name: Opposite-cut lower bound on purity loss
does: Use a single inflated joint-event ratio to exclude high purity.
use_when: One can compare observations on a doubled circle and separate short circles.
kind: bound
field: Operator theory
status: proved
checked: Scan author checked the trace inequality and equality event
source: [2026-12-19 L209–218](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L209-L218)
found: 2026-12-19
---

## Statement

For a positive trace-one operator $\rho$, $h=-\log\operatorname{Tr}\rho^2$, effects $0\le E,F\le I$, set $p(E)=\operatorname{Tr}\rho E$, $q(E,F)=\operatorname{Tr}(\rho E\rho F)/\operatorname{Tr}\rho^2$. For positive probabilities $h\ge\log[q(E,F)/(p(E)p(F))]$, with equality for proportional effects on one rank-one ray.

## Why it works

The positive sandwiches $\sqrt\rho E\sqrt\rho,\sqrt\rho F\sqrt\rho$ have product trace between zero and the product of traces. Resolutions of the identity give a normalized joint law.

## Limits

Its marginals may differ from $p$. An unobserved tensor factor can suppress purity without changing these ratios.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. A parity ratio above $e^{0.01}$ rules out the box. All-zero counts attain equality via projection to constants but are extremely rare.
