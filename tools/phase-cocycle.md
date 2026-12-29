---
name: Spherical phase rigidity for affine actions
does: Recover a common affine fixed point from a nonzero measurable spherical eigenprofile.
use_when: A group of Euclidean motions rotates directions and applies a translation phase.
kind: rigidity
field: Ergodic theory
status: proved
checked: CHECKED an independent bounded-orbit proof and the dimension restriction (assistant)
source: https://mathpreprints.org/NSHZH.SBZND/v1.pdf Lemma 5.1, pp. 28–29
found: 2026-12-26
---

## Statement

PROVED. Take $d\ge2$, any subgroup $\Gamma$ of Euclidean motions $(R,t)$, $0\ne c\in L^2(S^{d-1},d\sigma)$ for normalized area, and real $\lambda\ne0$. Suppose for each motion almost everywhere
$$c(R^{-1}v)=e^{i\lambda t\cdot v}c(v).$$
Then all motions fix a common point. For $\lambda=0$ and transitive closure of the rotation image, the profile is constant almost everywhere.

## Why it works

PROVED by extending the translation cocycle continuously and averaging. CHECKED shorter route. Rotates of $c$ are precompact by continuity and compactness of $O(d)$. Unbounded translations give a subsequence with pairwise distances tending to infinity in its tails. Its phase profiles have inner products tending to zero off diagonal because the spherical transform of $|c|^2$ vanishes at infinity. To see this, pass to converging rotation frames, use continuity in $L^1$, and apply one-dimensional Riemann–Lebesgue to the integrable latitude density. This contradicts precompactness. The bounded orbit of zero has a unique smallest enclosing ball by the parallelogram law, hence invariant center. At zero frequency use Haar averaging.

## Limits

On $S^0$ translations by multiples of $2\pi/\lambda$ give phase one. No decay rate follows from exclusion of eigenfunctions. I did not check the gas classification.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · No gap application seen. A continuous spectrum reaching zero passes the eigenfunction exclusion test. Failed as a gap criterion.
