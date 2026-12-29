---
name: One distance median for all patches of a singular blowup
does: Normalize a vanishing gap once so the limit is nonzero yet has zero infimum near the cone vertex.
use_when: Two nested minimizing boundaries might meet only at singular points and their separation can be much smaller than their distance to the tangent cone.
kind: rigidity
field: Geometric measure theory
status: proved
checked: Codex verified median selection with atoms, the order of the forcing estimate, and the capacity argument. Cone regularity is imported.
source: OpenAI math [260.10 §6, separation argument with one median](https://github.com/openai/math/blob/25d68c071b/preprints/Conformal-flow-and-the-Riemannian-Penrose-inequality-with-minimizing-frontiers-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $K\subset K'$ be canonical closed filled sets with multiplicity-one perimeter supports $\Sigma,\Sigma'$ in dimension $n\ge8$, $k=n-1$. Near contact in a smooth reference metric both obey
$P(E;B_r)\le P(L;B_r)+\Lambda r^{k+\alpha}$ for $L\triangle E\Subset B_r$, $\alpha>0$, all sufficiently small balls. All contacts are singular for both. Use a continuous positive conformal multiple of the reference metric to measure normal heights. At each contact, on every simultaneous common minimizing-cone blowup, suppose on compact regular patches with larger buffers that

- both supports converge smoothly as single graphs and the rescaled working metric has extensions converging in $C^2$ to Euclidean in normalized coordinates,
- the later positive normal height $\zeta_i$ over the earlier graph satisfies $L_i\zeta_i=F_i$, with uniformly elliptic, uniformly Hölder coefficients locally converging to those of $\Delta_C+|A_C|^2$,
- $-C_0\lambda_i\le F_i\le0$ and $F_i\le-c_0\lambda_i$ on a fixed inner ball, with patch-dependent positive constants and $\lambda_i>0$.

Then the supports are disjoint.

**CITED** Almost-minimizer compactness and the same-metric singular maximum principle give common cones with connected regular part.

## Why it works

**CHECKED** In normalized coordinates centered at contact take the lower median $q(r)$ of distance to $\Sigma'$ on $\Sigma\cap B_r$ with perimeter measure. Both closed median halves retain half the mass. Null contact gives $0<q(r)\le r$. For $R_i\downarrow0$ take $r_i\le R_i$ with $q(r_i)/r_i$ at least half the supremum over $(0,R_i]$. Then $q(\rho r_i)/q(r_i)\le2\rho$ for every $0<\rho\le1$.

**PROVED** Divide all rescaled heights by $a_i=q(r_i)/r_i$. Distance and height agree to relative $o(1)$ on smaller regular patches. A regular core omitting less than a quarter of the area meets both median halves. The lower half anchors weak Harnack on overlapping patches, with positive zero-order coefficient discarded. This gives local $L^p$ control before estimating the forcing. A positive zero-boundary solution with source $-1$ for the modified operator bounds $\zeta_i$ below by a constant times $\lambda_i$ on a smaller ball. Hence $\lambda_i/a_i$ stays bounded. Local elliptic compactness and the upper median half give one positive limit $W$ with $\Delta_CW\le0$. The same normalization gives $\inf_{B_\rho}W\le3\rho$ on the regular part.

**CHECKED** Truncate to $h=\min(W,1)$ after dropping the Jacobi potential. Testing with $\eta^2(1-h)$ gives $\int\eta^2|\nabla h|^2\le4\int|\nabla\eta|^2$. Singular dimension at most $k-7$ allows cutoffs of vanishing two-capacity. **CITED** Bombieri–Giusti weak Harnack on the whole minimizing boundary now contradicts positive mean and zero essential infimum.

## Limits

**ARGUED** Additive blowup errors can overwhelm $a_i$. Disconnected regular parts or forcing spikes without an inner lower bound break propagation. I did not verify those hypotheses for every flow slice.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — A median over weak-coupling configurations could normalize a small response only after proving a scale-uniform propagation inequality. A response supported on a rare winding sector can have median zero. No such propagation proved.
- **ARGUED** High-dimensional Penrose rigidity (2026-12-28) — Check the sign and relative size of the forcing on every fixed regular patch before trying a global maximum principle.
