---
name: Rotational energy with a prescribed momentum law
does: Split a singular weighted cost into a convex cumulative-mass functional and an exact misordering penalty.
use_when: A positive tracer law is conserved but its rank along trajectories need not be.
kind: comparison
field: Euler–Poisson stability
status: proved
checked: CHECKED by hand the threshold identity for mixed couplings and the radial integral.
source: https://arxiv.org/pdf/2612.37131v1 §2.1, Lemma 2.1, pp. 9–10 and §2.2
found: 2026-12-28
---

## Statement

PROVED (finite-energy case). Let $\mu=\rho\,dx$ on $\mathbb R^3$ with nonnegative axisymmetric density of mass $0<M<\infty$, $r$ the distance to the axis and $m(s)=\mu\{r<s\}$. Let $L$ be continuous on $[0,M]$, $C^1$ with $L'>0$ inside, $L(0)=0$ and $L'(u)\le Cu$ near zero. Put $J=\sqrt L$, $F(v)=\int_0^v L(u)\,du$. Couple $\mu$ to the pushforward of Lebesgue measure on $(0,M)$ by $J$, with conditional laws $\nu_x(dj)$ and finite cost $E=\int q(r)j^2\,d\nu_x\,d\mu$, $q(r)=1/(2r^2)$.

For $0<t<L(M)$ choose $r_t$ with $m(r_t)=L^{-1}(t)$. Then

$$E=\int_0^\infty F(m(s))s^{-3}\,ds+
\int_0^{L(M)}\!\!\int |q(r)-q(r_t)|\,|\nu_x\{j^2>t\}-1_{r>r_t}|\,d\mu\,dt.$$

Only $j=J(m(r))$ almost surely minimizes. For a second cumulative profile $m_0$, the convex remainder of the first term is the integral of $F(m)-F(m_0)-L(m_0)(m-m_0)$ against $s^{-3}ds$ when the terms are integrable.

## Why it works

CHECKED. Cylinders have zero mass, so the rank is uniform, even with empty annuli. The two tails have equal integral. Subtract $q(r_t)$ from their weight. On either side of $r_t$ their difference has the sign of the new weight. Equality forces identical tails for almost every threshold. For the sorted cost, insert $q(r)=\int_r^\infty s^{-3}ds$ and integrate ranks below $m(s)$ first. This avoids an axis boundary term.

## Limits

No uniform penalty per switched pair near a threshold. Squaring loses the sign for signed tracers. I did not check the free-boundary compactness and spectral hypotheses used later for orbital stability.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. Sorting Wilson link angles separately does not preserve plaquette products. Two noncommuting holonomies already obstruct reduction to a scalar rank.
