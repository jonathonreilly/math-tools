---
name: Inserting exact first hits in a martingale tree
does: Replace a jump across a prescribed level by a bounded number of steps preserving the original terminal law.
use_when: A stopping argument needs the value exactly at a boundary and a discrete protocol can overshoot.
kind: local-to-global
field: Martingale theory
status: proved
checked: CHECKED both conditional means, the return branch and the terminal distribution by hand.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/bell-posteriors/bell-posteriors.pdf §7.3, pp. 18–19
found: 2026-12-28
---

## Statement

PROVED. At a node $x$ in a convex set, let the child law $\pi$ have barycenter $x$. For each child $y$ use a measurable $0<\lambda_y\le1$ with $Z=\int d\pi/\lambda_y<\infty$. The transition can be refined into at most three martingale steps with the same final child law, visiting $x+\lambda_y(y-x)$ on the initial route selected for $y$. Choose $\lambda_y$ as the first boundary fraction from an interior point for each crossing segment, and 1 when there is no crossing. Then any path exiting first visits the boundary exactly. One active block per transition is preserved.

## Why it works

CHECKED. First select $y$ with law $d\pi/(Z\lambda_y)$ and move to the intermediate point. Its mean is $x$. Reveal $y$ with probability $\lambda_y$ and otherwise return to $x$. At a return draw a fresh terminal child from $\pi$. Direct arrivals give $\pi/Z$, returns give $(1-1/Z)\pi$. A return is possible only after a boundary visit. Keep the selected index in the filtration even if intermediate points coincide. Iterate on the refined tree for a finite list of nested boundaries. In the paper a normalized Gram matrix traverses the same segment with a positive change of parameter.

## Limits

ARGUED. The law of the path changes. Recompute conditional predictions. An arbitrarily small first fraction can make Z infinite on an unbounded state space. This construction need not preserve an imposed turn budget.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying at a stopping threshold of a bounded swap posterior. If the continuation estimate uses a physical revealed-link law, test whether it holds on the artificial interpolated states. Failure there kills the transfer. The refinement alone gives no spatial mixing estimate. Untested on Wilson data.
- Single-copy Bell crossing (2026-12-28) · PROVED use in the imbalance stopping argument.
