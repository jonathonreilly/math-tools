---
name: Improved oscillation bounds from forbidden thin contours
does: Use level geometry of a random stream function to exclude slowly varying approximate conservation laws.
use_when: A planar divergence-free drift has rough level sets at every level and the forcing controls flux along a typical contour.
kind: decay-and-gaps
field: Random walks in random environments
status: proved
checked: CHECKED (Codex) by verifying the covering exponents, order of limits and alternating-row obstruction. Brownian growth and probabilistic bootstrap not audited.
source: https://github.com/nitromannitol/Random-Manhattan-Walk/blob/7c7f87abdb2c0dfc830719a58d90cd210f059801/random-manhattan-walk.pdf pp. 6–7, 13, 16–19, Prop. 3.1 and Lemmas 3.4–3.5
found: 2026-12-28
---

## Statement

PROVED in an unreviewed draft. Give each row and column of $\mathbb Z^2$ an independent fair sign $b_e$ shared along its line. Orient edges in the positive coordinate directions. For any translate $Q$ of $\{0,\ldots,N\}^2$, $N\ge1$, there is a line-measurable $K_Q\ge1$ with $E\exp(cK_Q^4)\le2e$ for absolute $c>0$. If $\operatorname{div}(b[u]+v)=g$ in the interior, $[u]$ is the endpoint mean, divergence is outgoing minus incoming and edge differences satisfy $du=d_1+d_2$, then
$$
(|Q|^{-1}\sum_Q|u-\bar u|^2)^{1/2}\le K_Q\big[N^{-1/4}(\|d_1\|_2+\|v\|_2)+N^{-1/2}(\|d_2\|_1+\|g\|_1)\big].
$$
Use counting norms on edges and interior vertices. No boundary data.

## Why it works

PROVED mechanism. A failing sequence yields separated intervals of values on a line and an averaged sum of oscillations on segments at mesh $h$ bounded by $Ch^{.74-1}$. Choose a random separating level $\lambda$ and a smooth bump $\psi$ centered there of height one. The corrected current $N^{-1/2}(b[\psi(u)]+v[\psi'(u)])$ cancels the linear divergence error. Its flux approximates stream increments on crossed edges while its divergence and flux on typical grid segments tend to zero. Parity supplies a long dual contour.

CHECKED. Translate a grid of mesh $2^{-k}$ and count length-$2^{-n}$ pieces meeting the contour along grid lines, $n\ge k$. The level test costs the oscillation, giving mean $O(2^{k+.26n})$. Summable Markov losses allow $C2^{1.004k+.264n}$ simultaneously. At $n=k$ this gives upper box dimension at most $1.268$. At fixed $k$ close consecutive contour contacts around a grid cell, so their stream jumps $\gamma_N$ tend to zero by flux. Oscillation costs at most
$$C2^{-.48k}+C2^{1.004k+.264n}(2^{-.48n}+\gamma_N).$$
Take $N$, then $n$, then $k$ to infinity. The limit is a nontrivial continuum in one level, contradicting the paper’s simultaneous lower box bound $(1+\sqrt{17})/4$ for differences of independent Brownian paths.

## Limits

CHECKED. A fixed-level theorem would fail to justify the random choice. With alternating row signs $\xi_y$, $u=x+\xi_y/2$ solves the interior equation with $v=du/2$, $g=0$ since the vertical step reverses the sign. Its oscillation is order $N$ and the gradient norm order $N$, forcing $K_Q\gtrsim N^{1/4}$ on an event of probability $2^{-N}$.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct transfer. The planar potential and contour closure are essential. A smooth abelian stream with straight level lines already violates the dimension input.
