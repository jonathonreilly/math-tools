---
name: Weighted shell majorization by Haar subdivision
does: One-sided prefix tests recover a target shell pressure without assuming concavity of the angular pressure.
use_when: The weight can concentrate on atypical directions but stays fixed when a random subspace is repartitioned.
kind: comparison
field: Orthogonally invariant spherical models
status: proved
checked: CHECKED by Codex — checked transport by separation, fixed-vector concentration and the relative weighted loss. The Stiefel variational formula is not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L897-L963 §8, weighted shells | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L997-L1016 §8, one-sided tests
found: 2026-12-22
---

## Statement

**PROVED.** For fixed \(h\), take mutually orthogonal jointly Haar subspaces \(E_j\subset\mathbb R^M\) of dimensions \(n_j\), with \(n_j/M\to p_j>0,\ \sum p_j<1\). In their sum use Lebesgue weight \(e^{\sum_r f(y_r)}dy\) for bounded Lipschitz \(f\). For \(a_j>0\), let \(\Phi(a)\) be the limiting log weighted volume divided by \(M\) of shells \(|\|P_{E_j}y\|^2/M-a_j|\le\delta\), with dimension tending to infinity in probability along a common deterministic angular-limit subsequence, then \(\delta\downarrow0\). Equivalently add \(\tfrac12\sum p_j\log(2\pi e a_j/p_j)\) to the limiting log integral per coordinate with independent uniform directions at the prescribed radii. Set \(\Phi=-\infty\) if a coordinate vanishes.

Order \(a_j/p_j\) decreasingly. If \(b\ge0\) has the same total mass and \(\sum_{j\le i}b_j\ge\sum_{j\le i}a_j\) at each cut, then \(\Phi(b)\le\Phi(a)\).

## Why it works

**CHECKED.** Rearrange the source densities \(b_j/p_j\) decreasingly on intervals of lengths \(p_j\). Their cumulative graph dominates the target at the original cuts and hence everywhere by concavity. For any prices the best mass allocation pairs the largest densities with the highest prices. Summation by parts and separation therefore give a column-stochastic \(T\) with \(Tp=p,\ Tb=a\). Split old \(E_j\) independently into random orthogonal pieces of dimension fractions \(T_{ij}\), then join by new index \(i\). Integer allocations can preserve both margins by adjusting \(o(M)\) dimensions then rounding with fixed margins. The new decomposition has the same Haar marginal.

For each fixed old vector its squared fractions in these pieces have Dirichlet parameters half their dimensions (omit zero pieces), hence variances \(O(1/n_j)\) independent of direction. A narrow old shell lands in a slightly expanded target shell with failure \(\epsilon_M\to0\) uniformly per vector. Conditional Fubini bounds the expected *fraction of old weight lost* by \(\epsilon_M\). With probability at least \(1-\sqrt{\epsilon_M}\) that fraction is at most \(\sqrt{\epsilon_M}\). Both Haar marginal bounds then hold together. Take logs before shrinking widths.

## Limits

**CHECKED.** The entropy term belongs in \(\Phi\). This does not order bare angular averages. The fixed-vector guarantee would not allow a weight chosen after seeing the random subdivision. The paper uses a separate limiting argument at full output dimension.

## Tried on

- **ARGUED · SU(2) (2026-12-22), no direct transfer.** Test whether randomly subdividing a coarse boundary space leaves the joint law and the original Wilson weight unchanged. Independent Haar link integration does not imply Haar-distributed linear subspaces of modes. The relative-loss estimate alone could help when controlling an exceptional set under a concentrated positive tilt.
