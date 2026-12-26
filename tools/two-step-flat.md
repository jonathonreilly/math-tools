---
name: Detecting Euclidean lattice flats from two steps
does: Force a translation-invariant lattice distance in a CAT(0) space to be quadratic from equality on doubled generators.
use_when: Only short straight segments are known to be geodesic, but the pair distances are stationary.
kind: rigidity
field: Metric geometry
status: proved
checked: CHECKED by Codex by extending the finite-difference argument to every finite dimension.
source: https://arxiv.org/pdf/2612.41042v1 — §4, Theorem 2, (11)–(13), pp. 5–6
found: 2026-12-26
---

## Statement

PROVED for three generators. CHECKED extension. Let $x\mapsto p_x$ from $\mathbb Z^d$ into a complete CAT(0) space have translation-invariant pair distances, allowing coincident sites. If $d(p_0,p_{2e_i})=2d(p_0,p_{e_i})$ for each standard generator then
$$d(p_x,p_y)^2=(x-y)^TG(x-y)$$
for some positive semidefinite real $G$. The configuration lies in an isometrically embedded copy of the Euclidean quotient by $\ker G$.

## Why it works

Set $q(x)=d(p_0,p_x)^2$. The CAT(0) quadrilateral inequality on $0,x,x+u,u$ gives $q(x+u)+q(x-u)\le2q(x)+2q(u)$. For a generator $u$, $p_0$ is the midpoint of $p_{-u},p_u$, giving the reverse bound. Subtract $\sum_i q(e_i)x_i^2$ to obtain an affine function in each integer variable separately.

CHECKED. The remaining square-free polynomial grows at most quadratically by the triangle inequality. A nonzero higher-degree homogeneous part would grow faster on some integral ray. Evenness and $q(0)=0$ leave only quadratic terms. Positivity extends by scaling and continuity. Place rational points by dividing geodesics from the origin to common integer multiples. The distance formula on integer rays makes this consistent. Convexity gives the Euclidean upper bounds to $x$ and $-x$ from $y$. The midpoint inequality forces equality in both because their squared upper bounds sum to $2q(x)+2q(y)$. Complete by continuity.

## Limits

Translation invariance of distances to arbitrary offsets is needed. Subadditivity alone is insufficient, as the $\ell^1$ lattice shows. The paper's tensor price formula on flats uses a separate cited theorem.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. Reflection positivity does not assert exact midpoint equalities for a metric on Wilson observables. Test that equality on a doubled displacement before invoking this rigidity.
