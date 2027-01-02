---
name: A magnetization barrier invisible to signed pair influences
does: Separates uniform bounded spectral independence under all pinnings from fast single-site entropy dissipation.
use_when: An effective measure with many-body interactions is being judged from pair statistics.
kind: counterexample
field: Probability and Markov chains
status: proved
checked: CHECKED the crossing event and the half-block sign test by hand.
source: https://arxiv.org/abs/2612.46366 · H. Guo and C. Pan, Proposition 8.1, pp. 17–18. Half-block computation added here.
found: 2027-01-01
---

## Statement

**PROVED.** On odd $n\ge5$ signs, take $M=\sum_i x_i$ and density $(1+M^2)/(n+1)$ relative to independent fair signs. Every pinning has positive one-site probabilities at least $1/6$ and signed influence largest eigenvalue at most two. Any constant in $\operatorname{Ent} f\le C\sum_i E\operatorname{Ent}_i f$ is at least
$$
 \frac{n+1}{2n}\frac{2^{n-1}}{\binom{n-1}{(n-1)/2}}\sim \sqrt{\pi n/8}.
$$

## Why it works

**PROVED.** For pinned sum $t$ and $m$ free signs set $N=m+1+t^2$. Free means are $2t/N$ and pair moments $2/N$. For $m\ge2$ the common correlation is $2(m+1-t^2)/(N^2-4t^2)$ with largest influence eigenvalue $\max(0,(m-1)\rho,-\rho)$. The entropy of $1_{M>0}$ at a site vanishes unless all other signs sum to zero. On that layer both sign choices have numerator two. Counting gives the bound.

## Limits

**CHECKED.** Split the coordinates into two odd groups of asymptotically equal size and one unused sign, with independent reference sums $A,B$. Under the tilted measure the sign correlation is $2E_0|A|E_0|B|/(n+1)\to2/\pi$ by the central limit theorem and uniform integrability. The individual off-diagonal correlations are only $2/(n+1)$.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **ARGUED · Negative control.** Reject any proposed proof of record mixing that uses only bounded signed influence and one-site probabilities for all pinnings. Block signs violate the $15/16$ swap threshold despite the vanishing microscopic correlations.
