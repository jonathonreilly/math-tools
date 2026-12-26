---
name: Expanding covers that hide slow modes from scalar paths
does: Constructs converging bounded-time observations with collapsing ambient gaps and a persistent physical Fourier tail.
use_when: A probe looks spectrally sparse and the geometry or state space can change with resolution.
kind: counterexample
field: Brownian inverse problems
status: proved
checked: CHECKED by Codex by Brownian coupling, the three leading sidebands and the first eigenvalue.
source: https://hexagonmath.org/2612.08188v1, Section Convergent paths on diverging physical circles and appendix Proof of the phase-warp obstruction
found: 2026-12-26
---

## Statement

PROVED. On the round circle of radius $R$ use stationary angle $\Theta+W_t/R$ with uniform $\Theta$ independent of standard Brownian motion. Put $h_0(x)=\cos x+\sin(2x)/3$, $\epsilon=1/4$, $h_n(\theta)=h_0(n\theta+\epsilon\sin\theta)$ for integers $n\ge2$. For any finite $T$ the 2-Wasserstein distance with supremum path cost between the observation by $h_n$ on radius $n$ and $h_0$ on radius one is at most
\[
\tfrac53\left(\frac{2\pi\epsilon}{n-\epsilon}+\frac{2\epsilon\sqrt T}{n}\right).
\]
Yet for all sufficiently large $n$, the squared normalized $L^2$ distance to any real sensor on that physical circle using at most two positive Fourier frequencies, plus any constant, exceeds $0.007$.

## Why it works

The warped initial angle has density between $n/(n+\epsilon)$ and $n/(n-\epsilon)$ relative to uniform. Its distribution function couples it to uniform with the first indicated angular error. Use the same driver and the sine Lipschitz bound, then Doob’s inequality. CHECKED at $n,n+1,2n$ the limiting coefficients are $J_0(1/4)/2,J_1(1/4)/2,J_0(1/2)/(6i)$ by expanding the phase. Even $2((1/8-1/1024)/2)^2>0.007$ by the alternating series for the middle term, and the others are larger. At least one is missed.

## Limits

CHECKED the ambient first positive energy is $1/(2n^2)$ by Fourier diagonalization. If the warp is omitted the observed path laws agree exactly at every time while the same gap collapses. With the warp the asserted convergence is on fixed horizons. No uniform-in-time identification follows. I did not check the noisy inversion constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth using as a negative control on a scalar-to-full-field implication. The unwarped observable sees only multiples of $n$, hence misses the first harmonic completely. A claim using only convergence or a gap of one cyclic subspace fails here. This does not refute a full-trace criterion.
