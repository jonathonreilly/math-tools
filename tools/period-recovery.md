---
name: Gluing local recoveries with exact periods
does: Patches local low-energy potentials into a closed discrete cochain with prescribed periods even when the reference cochain has unbounded energy.
use_when: Local primitives have uniformly small errors and transitions by constants, but global winding must be preserved.
kind: construction
field: Discrete homogenization
status: proved
checked: CHECKED here by the exact edge product rule and testing a winding cycle.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Linear-Clock-for-Random-Walk-on-Tree-Weighted-Planar-Maps-October-5-2026/linear-clock-random-walk-tree-weighted-planar-maps.pdf — §4, annular reciprocity, recovery with exact unit period and conductance normalization
found: 2026-12-22
---

## Statement

**PROVED** (§4, finite-cover form). On each of a sequence of finite cell complexes take a closed real edge cochain $a$ and a fixed number $m$ of vertex weights $b_i\ge0$ summing to one. Use one orientation per edge and counting $\ell^2$. For every edge meeting the support of $b_i$, suppose a local potential $p_i$ is defined on its endpoints and $dp_i=a$ there. Let $v_i$ be defined on the same patches, with $\epsilon_i=\|v_i-p_i\|_\infty$. Write bars for endpoint means. Then
$$\alpha=a+d\sum_i b_i(v_i-p_i),\qquad
\|\alpha\|_2\le
\left(\sum_{e,i}\bar b_i(e)|dv_i(e)|^2\right)^{1/2}
+\sum_i\epsilon_i\|db_i\|_2.$$
Extend zero-weight products by zero. The new cochain is closed with exactly the same periods on every cycle. In particular, if the last sum vanishes in the limit and the weighted sum of squares has limsup $\le B$, then $\limsup\|\alpha\|_2^2\le B$.

## Why it works

**CHECKED.** The identity $d(bw)=\bar b\,dw+\bar w\,db$ cancels $a$ because $\sum_i\bar b_i=1$. Jensen and the triangle inequality give the bound. Around a cycle the added differences telescope, even if following the reference primitive once around changes it by one. Patching $v_i$ directly as a single-valued function would give period zero.

**PROVED** on a planar annulus, use projected angle increments divided by $2\pi$, with local branches and collars. If the relaxed energy density is $\lambda$ times Euclidean energy, the angular cost approaches at most $\lambda\log(R/r)/(2\pi)$ after removing collars. Pair against a unit radial voltage drop with limiting energy $\lambda\,2\pi/\log(R/r)$. The oriented pairing has magnitude one by summation by parts and total boundary winding, so $\lambda^2\ge1$. The opposite inequality comes separately from rotating the minimizing current.

## Limits

Vanishing mesh must preserve branch validity on whole edges. No bound on the raw energy of $a$ is used. The identification of the scalar density, recovery measures and the topological pairing in the random surfaces were not checked here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for direct gluing.** On two overlapping patches with noncommuting transition matrices the error need not be an additive single-valued function. Multiply successive transitions around a plaquette and test for a commutator. A real winding identity alone also works in the abelian case.
