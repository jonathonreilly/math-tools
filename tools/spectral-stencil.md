---
name: Certifying spectral derivatives from noisy time lags
does: Turn a grid fit of sines into a norm enclosure and a one-sided sign test on a compressed generator.
use_when: One can measure time correlations with deterministic errors and knows a spectral band.
kind: computation-to-proof
field: Quantum statistical mechanics
status: proved
checked: Codex checked the continuum padding and compression error independently of the optimizer.
source: https://hexagonmath.org/2612.06583v3 §5 minimax stencil and grid padding
found: 2026-12-26
---

## Statement

PROVED for the thermal multiplier, CHECKED in this form. Let $h=h^*$ have spectrum in $[-B,B]$, $0\le q\le1$ be a Borel function there and $E$ an orthogonal projection. Observe $C(\pm t_j)$ within operator norm $\epsilon$ of $E e^{\pm i t_j h}q(h)E$, $t_j>0$. For real weights $w_j$, put
$$D=\sum_j w_j(C(t_j)-C(-t_j))/(2i).$$
On a grid of covering radius $\rho$ in $[0,B]$ let $b$ bound $|\omega-\sum_j w_j\sin(t_j\omega)|$. Then
$$\|\operatorname{Re}D-Eh q(h)E\|\le b+\rho(1+\sum_j t_j|w_j|)+\epsilon\sum_j|w_j|=:R,$$
where $\operatorname{Re}$ is the Hermitian part. A unit vector with measured quadratic form below $-R$ certifies negativity.

## Why it works

CHECKED. The scalar error is odd and has derivative bounded by the parenthesis. Spectral calculus, multiplying by a contraction and compressing preserve the bound. Two errors cost only one $\epsilon$ after division by two. Minimize this displayed bound with auxiliary absolute-value variables or simply verify any proposed weights.

## Limits

A floating optimum is unnecessary and is no certificate. Recheck the grid inequalities with enclosures. Aliasing of mixtures is not resolved by single-frequency sampling rules. A growing bandwidth can erase the margin. The reported trials were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, rejected as a gap witness. Add a spectral atom below the proposed gap of weight smaller than the observation error. Every bounded time sample can miss it. A uniform estimate on a total class with scale control would be extra input.
