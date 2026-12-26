---
name: Conditional resampling at the first exit
does: Force uniform L1 midpoint excess from a single layer of independent multipliers despite arbitrary conditional shifts.
use_when: A tail is a sum of products with an unbounded and unpredictable depth.
kind: concentration
field: Probability in Banach spaces
status: proved
checked: CHECKED by Codex by conditioning twice and recomputing the variance mixtures and constants.
source: [First exits and the two first moments](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Independent-products-in-real-L1-asymptotic-midpoint-convexity-without-AUC-renormings-September-27-2026/build/sections/conditional.tex) · [Exponential excess](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Independent-products-in-real-L1-asymptotic-midpoint-convexity-without-AUC-renormings-September-27-2026/build/sections/exponential.tex) · [Gaussian polarization](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Independent-products-in-real-L1-asymptotic-midpoint-convexity-without-AUC-renormings-September-27-2026/build/sections/gaussian.tex) · [Bounded paths](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Independent-products-in-real-L1-asymptotic-midpoint-convexity-without-AUC-renormings-September-27-2026/build/sections/obstruction.tex)
found: 2026-12-22
---

## Statement

PROVED · On the countably branching rooted word tree attach independent copies of $W$ to nonroot vertices, and take the closed real $L^1$ span of products along root paths including the empty product 1. Let $u$ be in the span on a finite ancestor-closed tree containing the root and let $y$ belong to the closed space with zero conditional mean given those coordinates. Write $M=(\|u+ty\|_1+\|u-ty\|_1)/2-\|u\|_1$. For $K,t>0$ and $G$ standard normal,
$$
\begin{aligned}
 W\sim{\rm Exp}(1):\quad M&\ge \tfrac1{16}E(|G|-2K)_+\,(t\|y\|_1/3-\|u\|_1/K)_+,\\
 W\sim G^2:\quad M&\ge \tfrac1{12}\Pr(|G|\ge\sqrt2K)\,(tK\|y\|_1/(2\sqrt3)-\|u\|_1)_+ .
\end{aligned}
$$

## Why it works

Conditioning collapses each path to its last known vertex. Thus the kernel has finite codimension and finite sums in it are dense by subtracting the projection. Write $y=d+\sum_i W_i B_i$ with $d$ old and $i$ the first exits. The $B_i$ use old and strict descendant coordinates, independent across exits given the old data. With $S^2=\sum B_i^2$, centering and symmetrizing the whole terms gives $\|y\|_1\le2\sqrt{EW^2}\,ES$ by independent signs and Jensen. Centering $W$ first then symmetrizing $B$ gives $(\sqrt{EW^2-1}+2)ES$.

Now freeze all $B_i$ and resample **only** the $W_i$. The difference loses the shift. For exponentials its law divided by $S>0$ is centered Gaussian with random variance $2\sum B_i^2 W_i^{\rm fresh}/S^2$ by characteristic functions. First two moments 2 and at most 8 give probability at least $1/8$ of variance at least 1. The triangle inequality gives half the difference excess above $2KS$ as lower bound for original excess above $KS$. In $M=E(t|y|-|u|)_+$ restrict to $|u|\le tKS$, losing at most $\|u\|_1/(tK)$ of $ES$.

For squares, rotate each Gaussian pair by $45$ degrees. The difference has conditional variance $4\sum B_i^2G_i^2$, at least $2S^2$ with probability at least $1/12$ by the second moment. Apply even convexity to the half-difference directly, avoiding a union bound. Zero $S$ needs no division. Continuity passes to the closure.

## Limits

Freezing the descendant factors leaves just the first-exit multipliers available for this resampling. For bounded multipliers a single nonzero coefficient defeats uniform excess at large $K$. Gaussian tail constants deteriorate at small $t$.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct application. A freely resampled Haar link has bounded matrix entries. A single link already fails the required all-threshold excess. Conditional independence across disjoint exits would also need proof.
