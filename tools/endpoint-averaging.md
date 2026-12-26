---
name: Rectangle endpoint averaging with edge flux
does: Convert a lower bound on mixed increments into exponential loss of interior mass, even with a signed boundary flux.
use_when: Corner values are controlled only on a product of large sets, while edge errors can be charged to the same density.
kind: decay-and-gaps
field: Differential geometry and hyperbolic PDE
status: proved
checked: Codex checked disjointness, flux normalization and the discrete transfer variant in coverage.md.
source: https://arxiv.org/abs/2612.40212 §2 pp. 5–8, Lemmas 2.3–2.4 and (11)–(13), §4.4
found: 2026-12-26
---

## Statement

PROVED. On a closed rectangle take continuous $g,\rho,H,J$ with $g,\rho\ge0$. For every subrectangle $P$ assume
\[
 \Delta_P g:=g_{NE}+g_{SW}-g_{NW}-g_{SE}
 \ \ge\ \int_P\rho+\int_{\partial P}(H,J)\cdot n\,ds
\]
with outward normal $n$. Suppose $|H|,|J|\le B\rho$ everywhere and $g\le A\rho$ on $S_1\times S_2$ for compact axis subsets, $A>0,B\ge0$. For nested rectangles $I\subset O$, suppose each of the two axis gaps between corresponding sides in coordinate $i$ contains a subset of $S_i$ of length $\delta_i>0$. Then
\[
 \int_I\rho\le q\int_{O\setminus I}\rho,\qquad
 q=A/(\delta_1\delta_2)+B/\delta_1+B/\delta_2.
\]
With $k$ successive such collars and $q\le1$ at each step, innermost mass is at most $2^{-k}$ times outermost mass.

## Why it works

CHECKED. Independently draw a uniform endpoint from each of the four sets, enclosing $I$. Drop the two negative corners. Positive corners integrate over disjoint products in the collar, giving one factor $A/(\delta_1\delta_2)$. Extend the absolute vertical edge integrals to the outer height. Their strips are disjoint, giving $B/\delta_1$. Horizontal strips give the other term. Use $\rho$-mass additivity and iterate.

PROVED product selection. If $0\le\omega\le\pi$ and every increment is at least $-\eta$, pick $N$ with $2\pi/N+3\eta\le\pi/4$. Among $N$ equal vertical strips one has increment at most $2\pi/N$. Subtract bottom and left traces, restoring the shared corner. The residual lies between $-\eta$ and $2\pi/N+2\eta$ by splitting the complement into two rectangles. Bin each trace into eight intervals. The largest preimages retain fractions $1/(8N),1/8$ of the full sides, and oscillation on their product is at most $\pi/2$. Either the angle is at most $3\pi/4$ there or its supplement is after reflecting one axis. Thus for density $w\sin\omega$, $w>0$, one may take $A=(3\pi/4)/(w\sin(3\pi/4))$ in the chosen coordinates.

## Limits

A dense set of pairs need not contain a large product. The flux strips in different directions may overlap, so their coefficients add. Shrinking allowed widths with growing $A$ loses the iteration. I did not audit the global coordinate construction on variable-curvature disks.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing. For one varying torus length, the log trace at a sum of offsets has mixed increments given by the variance of transfer energies. Test whether enough of that variance survives relative to the measured purity loss. A nearly degenerate positive spectrum kills an argument from positivity alone. The discrete test in coverage.md uses a triangular sum to allow sparse good times. No Wilson lower bound yet.
- Optimal curvature of hyperbolic disks (2026-12-26) — PROVED in this source up to exponential order. ARGUED finer target is the optimal exponential rate. The fixed strip and eight-bin losses already prevent recovering the rate of the explicit surface of revolution by this estimate alone.
