---
name: Analytic transfer through a slit for products of contractions
does: Propagate a real-interval gain to a distant endpoint with a fixed power independent of the number of factors.
use_when: A local average fixes an invariant subspace exactly and has uniform strict contraction on its complement.
kind: comparison
field: Complex analysis and spectral theory
status: proved
checked: Checked the enlarged disk and constructed an explicit normalized logarithmic barrier (Codex, by hand)
source: OpenAI 238 [§7, analytic transfer](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-coordinate-sweeps-and-analytic-transfer-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. On a finite-dimensional complex Hilbert space take any finite ordered product

$$
 K(z)=\prod_j[(1-z)P_j+z Q_j]
$$

with orthogonal projections $P_j$, $P_jQ_j=Q_jP_j=P_j$, and $\|Q_j|_{\ker P_j}\|\le\kappa<1$ uniformly. Suppose $\|K(t)\|\le e^{-A}$ for $0\le t\le z_*$, $z_*>0,\ A\ge0$. Choose $r>1$ with $r\kappa\le1$, $0<u<v<\min(1,z_*,r-1)$. Then

$$
 \|K(1)\|\le e^{-\omega A},\quad
 \omega=\frac{\int_u^v \log(1/(1-t))\,dt}
 {(v-u)(1+\log(2/(v-u)))}>0 .
$$

CHECKED. This is an explicit normalization of the paper's barrier.

## Why it works

CHECKED. A factor equals identity on the invariant part and $zQ_j$ on its complement, so the entire disk has product norm at most one. For $G(z)$ replace $1-t$ in the numerator by $|z-t|$. The integral is continuous at the slit, harmonic off it, nonpositive on the outer circle, and maximized on the slit at its midpoint with exactly the chosen denominator. Apply the subharmonic maximum principle to $\log|\langle x,K(z)y\rangle|+A G(z)$ for unit vectors and evaluate at one. Zeros cause no problem.

PROVED application. Finite line sizes have a common strict complement norm by the equality case for products of projections and generation by edge transpositions. The small-parameter bound is obtained on unconditioned operators after a separate conditional induction.

## Limits

CHECKED. A bound only at $t=0$ is useless, as $K(z)=\kappa z$ shows. If the disk bound is $e^B$, the same proof yields exponent $-\omega A+(1-\omega)B$. A volume-sized $B$ destroys an order-one gain. Conditioning can introduce poles. I did not verify all constants in the small-parameter input.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing after blocking. The bare-link test fails. Use Haar averaging and a fixed-scale normalized plaquette convolution. A bare Wilson convolution tends to the identity on fixed spin as the coupling parameter grows, so its complement norm tends to one. This kills a uniform disk from that single-link estimate. A blocked family would need a gap in the local norm, compatible normalization and a real interval gain for the entire physical trace.
