---
name: Randomized renewal counts for bridge entropy
does: Replace two aligned renewal lists by independent bridges for a constant cost plus an entropy increment.
use_when: Prescribing the endpoint costs a logarithm per scale and the number of renewals can be randomized.
kind: multiscale
field: Random walks in random environments
status: proved
checked: CHECKED by Codex by deriving both density ratios and the conditional entropy chain. Spatial moment and contact estimates not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-under-strict-ellipticity-September-23-2026/paper.pdf §4 common blocks, §5 entropy comparison and dyadic sum | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-directional-zero-one-law-for-finite-range-dependent-random-environments-October-5-2026/directional-zero-one-finite-range.pdf §5 entropy comparison
found: 2026-12-22
---

## Statement

PROVED (renewal formulation extracted from the proof). Take two independent iid sequences of countable words, with possibly different laws. Each word carries a positive integer width and a vector in $\mathbb Z^q$. Cut both lists at successive equal positive partial widths. Assume the first such block exists almost surely, its width $K$ has finite mean, and its two vector sums $V_+,V_-$ have finite absolute first moments. Blocks are iid by enumerating their two finite prefixes. Put $S=V_++V_-$ and $h_j=H(\sum_{i=1}^j S_i)$ for iid copies, with natural entropy.

For integer $n\ge1$, independently of the lists take independent uniform counts $U,I_1,I_3\in[n,2n-1]$, $I_2\in[7n,8n-1]$. Skip $U$ blocks, retaining their sum $d_0$ of $S$. Take the next three consecutive groups of $I_i$ blocks. Record the two word lists $A,B$ in each group, their three common widths $H_*$, and $Z=d_0+X_A$, with $X_A$ the total vector of the three first-side lists. Let $P$ be this record law. Under $Q$ retain the joint law of $(H_*,Z)$ but resample all six lists independently given these data, each by running its original word process conditioned to hit that group's width exactly and stopping there. Then
$$D(P\Vert Q)\le2\sum_{i=1}^3[H(H_{*,i})-\log n]+\log4+h_{14n}-h_n.$$
If events at $n=2^j$ have summable $Q$-probabilities, the sum of their first $J$ actual probabilities is $O(J/\log J)$.

## Why it works

CHECKED. A pair of lists parses uniquely. For width $a$, its conditional density on the allowed count window relative to independent bridges is $u^+_a u^-_a/[nP(H_{*,i}=a)]$, where $u^\pm$ are renewal hitting probabilities. Thus the cost $D_0$ before recording $Z$ is at most the sum above without the factor two, bounded by the geometric entropy bound at mean $O(n)$.

Write $T=U+\sum I_i$. The extra cost is $H(Z\mid H_*)-H(d_0)$. By conditional data processing $I(Z;B\mid H_*)\le I(A;B\mid H_*)\le D_0$. Condition $(T,Z+X_B)$ on $B,H_*$ and expand in the order $Z,T$. Further conditioning the count on $A$ leaves uncertainty $H(U\mid d_0)$. Hence
$$H(T,Z+X_B)\ge H(Z\mid H_*)-D_0+H(U\mid d_0).$$
Subtract $H(U,d_0)$. External counts give the upper bound $\log4+h_{14n}-h_n$ for the difference. Finally $h_j$ is nondecreasing and $O(1+\log j)$ by comparison with an exponential lattice weight. Dyadic differences overlap at most four times. Binary divergence pays $\tfrac12\log J$ per unit of actual probability except on $O(\sqrt J)$ scales with reference probability above $J^{-1/2}$.

## Limits

Do not condition the reference lists on realizing the sampled alignment. It is a placement parameter. An endogenous count need not supply the entropy refund. This gives sparse bad scales, with no guarantee about prescribed mesh subsequences.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct application seen. An independent sequence of exact common cuts for two opposed Wilson cylinders would already require a substantial decoupling estimate. Test whether stitching multiplies scalar word weights or retains the whole boundary state. The latter fails the density calculation.
