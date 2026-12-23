---
name: Complex circle test for local stability
does: Disprove a proposed zero-free domain by restricting all variables to one complexified circle.
use_when: A pair-rotor theorem is being extended to a higher interaction.
kind: counterexample
field: Complex analysis
status: proved
checked: Scan author checked the four-link zero
source: Hexagon 2612.05780v1 [Ian D'Ambrosio, Theorems 1.1–1.2, 3.1 and 4.1](https://hexagonmath.org/pdf/2612.05780v1#page=4) [2026-12-22 L311–316](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L311-L316)
found: 2026-12-22
---

## Statement

For every $0<\epsilon<1$ the analytic polynomial $1+\epsilon\operatorname{tr}(U_1U_2U_3^{-1}U_4^{-1})/2$ has a zero with each complex unit quaternion satisfying $\Re h_1>|\Im h_\perp|$. The pair-rotor source instead uses ferromagnetic couplings with transverse domination and spherical contraction.

## Why it works

Set $q(z)=(\cos z,\sin z,0,0)$ and take $q(z),q(z),q(-z),q(-z)$ at $z=\pi/4+it$. The domain inequality reduces to $\cosh t>|\sinh t|$ but the half trace is $-\cosh(4t)$. Choose $\cosh(4t)=1/\epsilon$.

## Limits

This defeats the local approximant only. A global integral can remain zero-free. Stereographic contraction in the pair case must include the pole boundary.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed for direct four-link stability. A different domain or compatibility across several plaquettes would be needed.
