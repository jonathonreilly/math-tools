---
name: Suffix certificates for noisy descent
does: Turn a pilot minimum of reported norms into a guaranteed later stopping time with a last-iterate bound.
use_when: Error is relative and adversarial and the best previous iterate cannot be returned.
kind: bound
field: Convex optimization
status: proved
checked: Codex derived the anchored square and the strict threshold comparison by hand.
source: https://hexagonmath.org/2612.07570v1 §§2.1 and 3, Theorems 3–5
found: 2026-12-28
---

## Statement

PROVED — Let $f$ be convex and differentiable on a finite-dimensional Euclidean space with $L$-Lipschitz gradient, $L>0$, and lower bound $f_*<f(x_0)$. Write $g_i=\nabla f(x_i)$, $y_i=g_i+e_i$, $\|e_i\|\le d\|g_i\|$, $0<d<1$, $Q_i=\|y_i\|^2$, $G_i=\|g_i\|^2$. Take steps $-y_i/L$. Choose integers $0<m<N$. Put
$$
a=(1-d)/(1+d),\quad b=a(1-d)^2,\quad q=\min_{i<m}Q_i,\quad T=((N+1)/b-m)/(N-m).
$$
Stop moving at the first $i\ge m$ with $Q_i\le Tq$. This occurs before $N$ and $G_N\le 2L(f(x_0)-f_*)T/(mb)$.

## Why it works

CHECKED — Rescale $f$ by $1/L$ and the reports likewise so $L=1$. For any anchor $j$ set $z=g_j$ and
$$V_i=2(f_i-f_j-z\cdot(x_i-x_j))+2z\cdot g_i-\|z\|^2.$$
Smooth convexity gives $V_i\ge G_i$. Substituting $2(f_i-f_{i+1})\ge 2g_{i+1}\cdot y_i+\|g_i-g_{i+1}\|^2$ gives
$V_i-V_{i+1}\ge G_i-\|e_i\|^2+\|z-g_{i+1}-e_i\|^2-G_j$.
Thus $G_N+(1-d^2)\sum_{i=j}^{N-1}G_i\le(N-j+1)G_j$ on a no-hit path. Take the pilot minimizer $j$. A miss throughout implies $(N-j+1)q>b[m-j+(N-m)T]q=(N+1-bj)q$, impossible even for $q=0$. Descent during the pilot gives $amq\le 2(f_0-f_*)$.

## Limits

The policy permits zero steps after success. For one further positive step $-hy_i/L$, the sharp bound is $\|g_{i+1}\|\le\max(1/(1-d),h-1/(1+d))\|y_i\|$ by adding the radii and centre separation of the relative-error and cocoercivity balls. This alone does not control an entire tail. I did not replay the authors' formalization.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use seen. A flow in coupling would need an anchored suffix inequality for the defect on the same family. Convexity of the two log partitions separately gives no such inequality for their difference. Untested.
