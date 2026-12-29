---
name: Sparse changes invisible to an adaptive bilinear witness
does: Bounds the chance that a random restriction conceals a discrepancy selected from the perturbed data.
use_when: A global mismatch can be witnessed on a few summands but their indices are chosen after seeing the sample.
kind: comparison
field: Probability and hardness of approximation
status: proved
checked: Codex checked the likelihood and sharpened two constants. The game-specific block enumeration was not replayed
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §4.1–4.3, sparse projection and posterior witnesses, §6.1, resampling
found: 2026-12-26
---

## Statement

**PROVED.** Conditional on fixed exterior data, take independent finite blocks. Independently mark each index with probability $0<\beta<1$ and draw the block from $Q_i$ if marked and $P_i$ otherwise. Suppose $0\le l_i=dQ_i/dP_i\le L$ with $1\le L<\infty$. In $n$ blocks the output law differs from $\prod P_i$ by at most $\frac12\sqrt{(1+\beta^2L^2)^n-1}$ in total variation. For one uniformly chosen replacement the bound is $L/(2\sqrt n)$. Any selection of at most $k$ indices measurable in the outputs and independent randomness hits a mark with probability at most $k\beta L/(1-\beta)$ in the independent marking experiment.

Let $H=\sum H_i$ be fixed, possibly with overlaps, and let a hidden subspace $H'$ contain every unmarked $H_i$. For two bilinear forms on $H$ chosen from the outputs and independent randomness, the probability of full disagreement but equality on $H'\times H'$ is at most $2\beta L/(1-\beta)$.

## Why it works

**CHECKED, sharper constants.** Under the reference law $E l_i=1,\ E(l_i-1)^2\le L-1$. The density is $\prod_i(1+\beta(l_i-1))$ or $n^{-1}\sum_i l_i$ for a single replacement. Computing its variance and using Cauchy–Schwarz allows $L^2$ to be replaced by $L-1$ in the first bound and $L$ by $\sqrt{L-1}$ in the second. Given the entire output, the posterior at any selected index is
\[
 \frac{\beta l_i}{1-\beta+\beta l_i}\le q=\frac{\beta L}{1-\beta+\beta L}.
\]
A nonzero difference has a nonzero restriction on some $H_i\times H_j$ by bilinearity. Select the first such pair. One of these two indices must be marked if restriction hides the difference, giving $2q$. No union over all pairs occurs.

## Limits

The event is a joint probability. Conditioning first on decoder agreement, seeing the flags or using a second sample with informative correlations can destroy the posterior estimate. In §6 the second lift is generated on the original latent blocks before identifying the witness. For fixed $L$, $\beta=n^{-2/3}$ hides a diverging number of changes. Verify the dependence of $L$ on the block law first.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Conditional independence is plausible for interiors separated by fixed boundary links. First bound the likelihood of projecting one interior under that conditioning. A singular projection or a bound growing faster than the available thinning defeats the comparison. No two-interior witness for the entire trace defect is known.
