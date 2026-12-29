---
name: Quantile widths for moving poles
does: Exclude a common nonatomic pushforward when a random pole can approach a fixed source point.
use_when: An uncontrolled additive or logarithmic normalizing constant makes moment bounds unavailable.
kind: rigidity
field: Geometric measure theory
status: proved
checked: Codex verified the collapse in probability and a shorter two-copy proof by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/paper.pdf (Bounded-scale case, final obstruction) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/bounded.tex#L236-L328
found: 2026-12-28
---

## Statement

PROVED. Let \(\mu,\nu\) be nonatomic Borel probabilities on \(\mathbb C\). There is no law on finite complex quadruples \((a,b,u,v)\) with \(a\ne u,\ b\ne v,\ u\in\operatorname{supp}\mu,\ v\in\operatorname{supp}\nu\) almost surely, \(a\sim\mu\) independent of \((u,v)\), and almost surely
\[
 \left(z\mapsto b+\frac{(u-a)(v-b)}{z-a}\right)_*\mu=\nu
\]
on the Riemann sphere. The variable \(b\) can depend on the rest.

## Why it works

The log distance to \(v\), with sign reversed, has the law of \(X_a-\log|v-b|\) for \(X_a=\log(|Z-a|/|Z-u|)\), \(Z\sim\mu\). The paper integrates a continuous bump of the tail probability over thresholds. Bumps supported strictly inside \((0,1)\) give finite translation-invariant widths that tend to zero when a variable converges to zero in probability.

CHECKED alternative. Subtract two independent copies for each fixed quadruple. The shift disappears, so the resulting law depends only on \(a,u,v\). By independence and Fubini, fix a typical \((u,v)\) and choose admissible \(a_j\to u\) from a full \(\mu\)-measure set. Both copies of \(X_{a_j}\) tend to zero almost surely off a countable exceptional set. Hence two independent copies of \(-\log|Y-v|\), \(Y\sim\nu\), must agree almost surely. That requires a point mass in log radius. Support at \(v\) and absence of an atom there force positive mass both arbitrarily close and at a positive distance.

## Limits

Concentration on a circle around a point outside the support defeats the last argument. Independence is used for access to the pole limit with the target fixed. No quantitative separation rate or check of the paper's limiting extraction.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. A change of gauge does not supply the required family of moving inversions of a common boundary law.
- Planar pinned-distance problem (2026-12-28) — ARGUED, open. Seek a quantitative version using a two-annulus lower bound and a uniform small-ball estimate. Atoms in a rescaled limit kill this test.
