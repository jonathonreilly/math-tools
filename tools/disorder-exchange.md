---
name: Two-replica curvature in disorder variances
does: Establish joint concavity of a quenched pressure by conditioning on two samples.
use_when: The base law has a sample-exchanging symmetry acting orthogonally on every feature.
kind: comparison
field: Probability
status: proved
checked: Scan author checked a biased single-sign violation
source: Hexagon 2612.05167v1 [Yan Ru Pei, Theorem 2 and equations (2)–(4)](https://hexagonmath.org/pdf/2612.05167v1#page=3) [2026-12-21 L317–329](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L317-L329)
found: 2026-12-21
---

## Statement

For compact spins with bounded features $X_i$, base probability $\mu$ and independent standard Gaussian blocks $J_i$, let $P((b_i^2))=E\log\int e^{\sum b_iJ_i\cdot X_i}d\mu$. If every pair admits a base-law-preserving transformation exchanging its members and inducing a fixed orthogonal action on each feature block, $P$ is concave on nonnegative variances.

## Why it works

Given two independent Gibbs replicas the negative log density of $J$ has Hessian $I+2D_b C D_b$, $D_b$ the block scaling and $C$ conditional feature covariance. Exchange centers the disorder pairing with the replica difference. Apply Brascamp–Lieb there, then use conditional difference second moment $2C$. The diagonal Hessian bound in $b$ cancels the first derivative term in variance coordinates by Gaussian integration by parts.

## Limits

For one sign biased by $h$, the second derivative at zero variance is $(4\operatorname{sech}^2h-6\operatorname{sech}^4h)/4$, positive for $\operatorname{sech}^2h<2/3$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed under generic deterministic plaquette biases. Uniform sign base with centered Gaussian couplings qualifies. Concavity of two pressures would still leave the sign of their difference open.
