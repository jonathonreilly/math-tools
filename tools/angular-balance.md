---
name: Critical angular Fourier average from two ball bounds
does: Bound mean squared line transforms at finite resolution with a logarithm at complementary dimensions.
use_when: Direction measures are singular and simultaneous scalar projections must be controlled without Fourier decay.
kind: bound
field: Geometric measure theory
status: proved
checked: Codex checked the annular power, cutoff tail and complementary-dimension variant.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/paper.pdf) §6, half-dimensional Fourier estimate [TeX lines 163–255](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Falconer-distance-conjecture-in-all-dimensions-September-23-2026/build/sections/05_profiles_tests.tex#L163-L255)
found: 2026-12-22
---

## Statement

PROVED at $s=t=d/2$. CHECKED in the following form. In $d\ge2$ let $\alpha$ be a probability on a set of diameter at most $D<\infty$ in $\mathbb R^d$, $\xi$ a subprobability on $S^{d-1}$. For $1\le H\le R$ assume $\alpha(B(x,r))\le Kr^s$ for $H^{-1}\le r\le1$, $\xi(B(w,r))\le Lr^t$ for $R^{-1}\le r\le1$, all centers, $K,L\ge1,\ 0\le s\le d,\ 0\le t\le d-1$. With $\widehat\alpha(v)=\int e^{-ix\cdot v}d\alpha(x)$,
$$
 \int_{-H}^H\!\!\int |\widehat\alpha(\lambda w)|^2d\xi(w)d\lambda
 \le C_{d,D} KL \left(1+\sum_{1\le B\le H,\ B\ {\rm dyadic}} B^{d-s-t}\right).
$$

## Why it works

CHECKED. Push $d\lambda\,d\xi$ on $B\le|\lambda|\le\min(2B,H)$ to frequency space. A unit ball costs $O(LB^{-t})$ by two caps and bounded radial length. Translate the source, reproduce its transform with a fixed smooth spatial cutoff, and use Cauchy–Schwarz. The resulting positive convolution of the frequency measure with a rapidly decreasing kernel is bounded by $CLB^{-t}$ on $|v|\le4B$. Beyond $4B$ it is $O_M(B(1+|v|)^{-M})$. A Fourier Gaussian majorant bounds the inner Lebesgue square integral by
$CB^d\iint e^{-cB^2|x-y|^2}d\alpha(x)d\alpha(y)\le CKB^{d-s}$
using only radii at least $1/B$. Take $M>2d+2$ so the outer integral is absorbed even if $d-s-t<0$. The interval $[-1,1]$ costs two.

## Limits

This is an average over directions, with a logarithm at equality. Normalizing a restricted directional law can inflate $L$. The radial preparation of such laws is separate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. No subcritical margin is known and $\log H$ grows with the cutoff.
- Pinned Falconer problem — ARGUED, untested. Verify a uniform cap estimate for directions remaining at a fixed pin before applying the average.
