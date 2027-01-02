---
name: Support localization by a summable deletion budget
does: Upgrade weak continuity of finite laws to moment continuity while deleting at most a chosen mass and introducing no atom.
use_when: An outlying atom of vanishing mass may escape and nearby atoms can split unpredictably.
kind: construction
field: Topology of probability measures
status: proved
checked: CHECKED the loss bound, localization and simplex obstruction by hand. The author's Lean development was not replayed.
source: https://hexagonmath.org/2612.09681v1 §§2–4, Regularization and Hereditary supports
found: 2026-12-29
---

## Statement

PROVED. On finitely supported probability laws on any metric space $E$ there is an isometry-natural deformation $T_s$, $0\le s\le1$, starting at the identity, with support contained in the input support and total variation distance (supremum over sets) at most $s/2$. It is jointly continuous separately for each choice of weak topology, $W_p$ for $1\le p<\infty$, or quotient topology $Q$ from the disjoint union of all $E^m\times\Delta^{m-1}$ via weighted lists. For $s>0$ the input may be weak and output $W_p$. For any open $U$ containing the support at input $\mu$, nearby weak inputs and nearby positive times have output supported in $U$.

Restrict supports to a family containing singletons and closed under nonempty subsets. A continuous support-decreasing map from weak to $Q$ exists exactly when each point has a neighborhood with a finite bound on sizes of allowed supports contained in it.

## Why it works

Set $r_j=1/(j+1)$ for $j\ge0$, $K_j=(1-d/r_j)_+$ and $q_j(x)=[2-\mu(K_j(x,\cdot))/r_j]_0^1$ with clipping. Put $b_j=s(r_j-r_{j+1})/2$ and
$$w(x)=1-\sup_j q_j(x)\frac{b_j}{\max(b_j,\mu(q_j))},\qquad T_s\mu=w\mu/\mu(w),$$
using $0/0=0$. CHECKED. Integrated loss beyond index $m-1$ is at most $sr_m/2$. The denominator is at least half, and normalization changes a set probability by at most the removed mass. Truncate before taking weak limits of the integrals. Choose one scale with $2r_j$ below every input mass and the corresponding doubled balls inside $U$. Then $\mu(q_j)=0$. Nearby, the budget covers this entire test and all points outside $U$ have local mass below $r_j$, so they disappear.

Under a local face bound, localization confines any convergent output sequence at positive time to one compact set and bounded list length. Conversely, on any finite face a continuous face-preserving simplex map must hit full support. Otherwise normalizing the positive deficits from the uniform vector gives a Brouwer fixed point at which every output coordinate is strictly below average. Shrinking faces of unbounded size would thus contradict compactness in $Q$.

## Limits

The supremum enables complete deletion by one scale. Uniform convergence is needed for integrated losses only. No positive-time support-size bound follows from the mass bound alone.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. On a finite boundary cubature it can trim outliers. A rare atom weighted by the reciprocal of its probability contributes order one to an unbounded observable even when removal costs little total variation. This kills a direct transfer to partition-function ratios without uniform integrability.
