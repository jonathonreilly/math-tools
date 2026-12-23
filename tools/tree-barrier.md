---
name: A separately convex barrier for axis martingales
does: Force a nonzero mean absolute residual even when its signed mean vanishes at the root.
use_when: Splittings preserve a barycentre and change only one component at a time.
kind: counterexample
field: Calculus of variations and composites
status: proved
checked: CHECKED here by hand, all slopes, gluing, leaf factors and second-moment bound
source: https://arxiv.org/pdf/2612.32605v1 §§3.1–3.2 pp. 4–7, Lemmas 2–3
found: 2026-12-22
---

## Statement

PROVED. Start a finite binary martingale tree at $(25f-11,0,0)$, $0\le f\le1$. Each parent is the probability-weighted mean of its children, differing only along one coordinate axis. At leaves assume $X+Y+Z=25\chi-11$ with $\chi\in\{0,1\}$. Then
\[
 R=\mathbb E[(1-\chi)(Y-3Z+3)^2+\chi(Y+3Z-6)^2]\ge10/2213.
\]
In particular, the two affine leaf equations cannot both be satisfied on their phases. Independent Bernoulli cuts $\xi_1,\xi_2$ of means $2/5,1/5$ give zero residual for $\chi=1_{\xi_1\ne\xi_2}$, $Y=15\xi_1-6$, $Z=5\xi_2-1$, $X=25\chi-11-Y-Z$. This law is excluded.

## Why it works

Put $r_0=Y-3Z+3,r_1=Y+3Z-6$, $l=X+Y+Z$. Cancel both square terms in
\[
 P=r_0r_1-2(l-14)r_0+(l+11)r_1
 =-XY+9XZ+8YZ-12X+24Y-36Z.
\]
This is separately affine, but its root value vanishes at $f=11/25$. Set $b=P/10$, $w=(2X/3,4Y/3,2Z)$. Use $\Gamma=2|b|$ except inside $|b|<1,\ |w|<1$, where one takes the maximum with $1+b^2-|w|^2$.

CHECKED in the ellipsoid the absolute slopes of $P$ are at least $12-\sqrt{333}/4$, $24-\sqrt{73}/2$, $36-\sqrt{873}/2$ respectively. Dividing by ten beats the three coordinate slopes of $w$. Hence the added quadratic is convex on each active coordinate segment. At the boundary it is no larger than $2|b|$, so a chord dominating the baseline also dominates it between active endpoints. At the root $\Gamma\ge1$. At leaves $11\le|l|\le7|w|/4$, hence $\Gamma=|P|/5$. Iterated Jensen gives $\mathbb E|P|\ge5$.

There $P$ factors as $r_0(r_1+50)$ or $r_1(r_0+25)$. Coordinate products are separately affine, so cross moments vanish and $\mathbb E(Y^2+Z^2)\le625 f(1-f)$. Cauchy–Schwarz yields $25\le R(2720+2\mathbb E Y^2+18\mathbb E Z^2)\le11065 R/2$.

## Limits

Simultaneous coordinate changes can destroy the inequality. The paper randomly assigns each node to one direction class to extend to fractional selectors, dropping a nonnegative diagonal contribution with the correct sign. Transferring to conductivity measurements needs additional moment extraction. I did not replay those estimates or the external Lean files.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED use this to falsify sequential one-channel approximations. Test whether a single revealed link updates two conditional means at once. If so the exact axis premise fails. A barrier giving a lower residual is not by itself an upper pressure bound.
- Morrey’s planar rank-one convexity question (2026-12-22) — ARGUED check every rank-one direction in the proposed embedding. Separate convexity on three axes alone is insufficient. The source reaches four columns.
