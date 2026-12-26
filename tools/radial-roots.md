---
name: Radial root rigidity along a periodic orbit
does: Force an invariant plane curve to have only two homogeneous components and constrain their degree gap.
use_when: The vector field is Euler dilation plus a single homogeneous nonlinearity and a periodic trajectory lies on a polynomial curve.
kind: rigidity
field: Planar polynomial dynamics
status: proved
checked: CHECKED by scan author by differentiating the complex rescaling and comparing lowest and highest cofactor terms.
source: https://arxiv.org/pdf/2612.40505v1 Theorem 6.1 pp. 7–8 and Corollary 6.2 p. 9
found: 2026-12-26
---

## Statement

PROVED. For the real planar vector field $X(z)=z+P_{2k+1}(z)$ with $k\ge1$ integral and $P_{2k+1}$ homogeneous of degree $2k+1$, let a nonconstant periodic orbit lie on an irreducible real polynomial $G$ of degree $d$ and order $j$ at the origin. Then $G=G_j+G_d$ with homogeneous parts of even degrees $j<d$. If $j=0$ then $d\mid 2k$. If $j>0$ then $d-j=2k$.

## Why it works

PROVED. By Bézout the curve is absolutely irreducible and $XG=KG$. At a generic point $z_0$ of the orbit $G(sz_0)$ has degree $d$, order $j$ and a simple root at 1. The radial derivative cannot vanish identically on the orbit since divisibility would force homogeneity. For any nonzero complex root $s_0$ set
\[
 s(t)^{2k}=1+(s_0^{2k}-1)e^{-2kt}.
\]
Use a continuous branch through $s_0$ on a forward or backward half-line avoiding a possible zero. CHECKED. Since $s'=s^{1-2k}-s$, $(s z)'=s^{-2k}X(sz)$, so the cofactor equation keeps $G(sz)=0$. At integer multiples of the period this gives infinitely many radial roots unless $s_0^{2k}=1$.

PROVED. Constant scaling now preserves the curve up to a scalar by Bézout. The nonzero roots are a group and all simple by transport from 1. Its order $d-j$ divides $2k$, and the degrees are congruent modulo $d-j$. Every ray is visited because a zero angular speed would make that line invariant. Neither form can vanish in any real direction without a common linear factor, hence both degrees are even. If $d-j<2k$, the degree-$d$ equation reads $K_{d-j}G_j=(d-j)G_d$, forcing $j=0$.

## Limits

The half-line choice matters for complex roots. Mixed nonlinear degrees destroy the time rescaling. This controls the support of a polynomial for an existing orbit, without an existence theorem.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No analogous periodic scaling identity for the Wilson action seen.
- Hilbert's sixteenth problem, ARGUED. A test for candidate invariant curves in the homogeneous subclass. Adding a quadratic perturbation first requires a new scaling equation.
