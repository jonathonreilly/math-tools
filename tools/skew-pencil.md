---
name: Detecting odd quaternionic rank with a skew pencil
does: Turn three approximate unitary relations into exact restrictions on block ranks.
use_when: Spectral rounding gives an odd weighted rank but the coefficient division rings are unknown.
kind: rigidity
field: Real and quaternionic matrix analysis
status: proved
checked: Codex · recomputed the singular margin and the Pfaffian and inertia implications
source: https://hexagonmath.org/2612.09404v1 §§2–4, rank rounding and the coefficient field
found: 2026-12-29
---

## Statement

PROVED · Consider finitely many spaces $E_j^{l_j}$, $E_j=\mathbb R,\mathbb C,\mathbb H$, with integer weights $m_j\ge1$. On each space suppose two unitaries $U,V$ satisfy, in operator norm, for $0\le b\le3/25$,
$$\|U+U^*\|,\ \|V+V^*\|\le6b,\qquad\|U^*V+V^*U\|\le7b.$$
Then $4\mid l_j$ on real blocks and $2\mid l_j$ on complex blocks. If $\sum m_jl_j$ is odd, some quaternionic block has both odd rank and odd weight.

## Why it works

CHECKED · For $x^2+y^2=1$ real, $xU+yV$ has smallest singular value at least $\sqrt{1-7b/2}$ by expanding its Gram. Removing its Hermitian part costs at most $3\sqrt2 b$. Even at $3/25$, the squares compare as $0.58>0.2592$. This gives an invertible skew-adjoint path to the negative at the antipode. Real skew matrices are even dimensional and the Pfaffian would reverse sign in dimension two modulo four. Over the complex field multiply by $i$ and use constant Hermitian inertia.

PROVED · §3 obtains integer ranks by controlling $\tau P(1-P)^2$ for positive cell Grams with weighted trace. For eigenvalues below $1/2$ this charges at least a quarter of the eigenvalue. Above it charges at least half the squared distance to one. Compare $\tau(2P-P^2)$ with the rounded integer and transport ranks along projections at distance less than one.

## Limits

This identifies a coefficient field only under simultaneous constraints. I did not audit all blowup errors, the capacity argument or the arithmetic inputs. A single approximately skew unitary allows complex rank one.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) Potential use for classifying a low sector, untested. Require two actual almost skew anticommuting unitaries on that same spectral projection. Test first on gauge singlets where the gauge action is trivial. The fundamental representation alone does not supply them.
