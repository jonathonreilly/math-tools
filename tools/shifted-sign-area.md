---
name: Stable nodal area from shifted signs
does: Lower-bound a zero set by an open sign condition and estimate its expectation without controlling critical zeros.
use_when: Approximate waves have reliable signs but their nodal sets may change topology under perturbation.
kind: bound
field: Nodal geometry
status: proved
checked: Codex verified the offset averaging argument and a dimension-independent formulation of the probability criterion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §3, sign functional and profile-independent gain
found: 2026-12-22
---

## Statement

**PROVED** for a three-dimensional chart. **CHECKED** for a finite collection of disjoint open cubes $P$ in $\mathbb R^d$, $d\ge2$, shifts $s_P>0$ and a continuous real $f$. Put
\[
 F(f)=\sum_{P,i=1,\ldots,d}\frac1{s_P}
 \int_{\{x\in P:x+s_P e_i\in P\}}\mathbf1_{\{f(x)f(x+s_P e_i)<0\}}\,dx,
\]
where the sum runs over each cube and each axis. Then $F$ is lower semicontinuous in the uniform topology, invariant under multiplication by an everywhere positive continuous function, and bounded above by $d\,\mathcal H^{d-1}(\{f=0\}\cap\bigcup P)$ with Euclidean normalization. For a metric uniformly comparable to Euclidean, multiply by the corresponding projection Lipschitz factor to power $d-1$.

For a jointly measurable random continuous $f$, if on a subset of each cube of volume at least $|P|/2$ all shifts stay inside and the sum of their sign-change probabilities is at least $p>0$, then $\mathbb EF\ge(p/2)\sum_P |P|/s_P$.

## Why it works

**CHECKED.** For one axis write the coordinate as $r+js_P$, $0\le r<s_P$. Opposite signs imply a zero in the open intervening slab. For fixed offset the slabs are disjoint, and orthogonal projection does not increase Hausdorff measure. Sum and average in $r$. Strict inequalities survive uniform convergence pointwise, so Fatou gives lower semicontinuity. The probability assertion follows by integration. Since $F\le d\sum|P|/s_P$, discarding an event of probability $o(1)$ retains a positive fraction of the expected gain for fixed $p$.

**PROVED.** The paper takes $s_P=\epsilon/(n\ell_P)$ for local frequency scale $\ell_P$. Normalization cancels the common real envelope in Gaussian correlations. With common nonnegative weights on waves, summing $1-\cos\theta_i\ge\theta_i^2/4$ for $|\theta_i|\le1$ detects phase motion along at least one axis. Gaussian pairs with bounded standardized means and correlations in a compact subset of $(-1,1)$ then have uniformly positive probability of opposite signs.

## Limits

**CHECKED.** The statistic is one-sided. An everywhere nonnegative function can have a large zero set and zero score. The shifts and partition must stay fixed in the persistence argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** The finite-volume transfer kernel is positive. A sign-change score on signed test eigenfunctions would bound their zero sets and supplies no uniform constraint on their eigenvalues.
- **ARGUED · Lower-dimensional power excess for the smooth Yau bound (2026-12-22).** The score survives the metric limit. The open step within this batch is a power-sized reusable phase gain in dimensions three or four.
