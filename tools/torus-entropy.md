---
name: Sharp linear entropy cost for inverse Laplacian energy
does: Bound a two-dimensional Coulomb energy by entropy with unit linear coefficient and an explicit quadratic correction.
use_when: A stability threshold is lost if the small-entropy constant exceeds one.
kind: bound
field: Kinetic theory
status: proved
checked: Codex checked the conditional kernel comparison, Fourier factors and quadratic completion for the elementary version.
source: https://hexagonmath.org/2612.06693v1 §4 torus inequality and Appendix B sharpening
found: 2026-12-26
---

## Statement

PROVED. On the square torus of periods $2\pi$ use normalized Haar measure and Fourier coefficients. For $p\ge0$, $\int p=1$, $D=\int p\log p<\infty$,
$$\tfrac12\sum_{k\in\mathbb Z^2\setminus\{0\}}|\widehat p(k)|^2/|k|^2\le D+\tfrac12 D^2.$$
The paper also proves the sharper $D+5D^2/12$ in its sharp-constant appendix. The shorter version suffices for the threshold.

## Why it works

Write $p=q(x)r_x(y)$ with $q$ the marginal and $d=D(q)$. The circle Lebedev–Milin inequality (CITED) gives $\sum_{n>0}|\widehat r(n)|^2/n\le D(r)$ by testing against the series with coefficients $\widehat r(n)/n$. A second circle estimate gives $\int q\phi^2\le(1+2d)\int(\phi^2+\phi'^2)$. For this apply the same exponential inequality to $\phi^2/2$ after normalizing the last integral to one. The paper bounds $\sum|n||\widehat{\phi^2}(n)|^2$ by $4\int\phi'^2$ in that normalization. It separates the mean and symmetrizes the cubic term into $j,l,j+l$ with $j,l>0$, so Cauchy–Schwarz spends the slack $n^2-n$ on the large frequency.
CHECKED. For the periodic resolvent $K_n$ of $n^2-\partial_x^2$, $nK_n(t)=\pi\cosh(n(\pi-|t|))/\sinh(n\pi)\le K_1(t)$ for $n\ge1$, by maximizing the ratio at zero. Positivity and the form bound give a weighted norm at most $(1+2d)/n$. Apply this to $\widehat r_x(n)$ and pair opposite frequencies. The zero mode in $y$ costs $d$, the rest at most $(1+2d)(D-d)$. Complete the square in $d$. Heat smoothing and Fatou remove positivity and smoothness restrictions.

## Limits

The first harmonic $1+\epsilon\cos x$ saturates the linear coefficient to second order. The sharper appendix adjusts Fourier weights to recover quadratic slack. Its case estimates were not independently verified. Dimension and normalization matter.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, failed by direct dimension change. Concentrate a unit density in a ball of radius $r$ on the four-torus with constant density there. Modes up to $c/r$ remain bounded below, giving order $r^{-2}$ against order $\log^2(1/r)$. Any slice version still needs control of modes normal to the slice.
