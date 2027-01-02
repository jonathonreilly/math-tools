---
name: Denjoy strips with vanishing connection cost
does: Build a bounded open set whose infimal connecting length is zero but no null set connects it.
use_when: A minimizing sequence can escape to a boundary where a collapsing observable loses its uniform Lipschitz bound.
kind: counterexample
field: Geometric measure theory
status: proved
checked: Codex checked the equidistributed case by Abel summation and the null-image test.
source: https://arxiv.org/pdf/2612.35932v1 §2 Lemmas 3–9, Thm. 1, pp. 2–7, contrast Prop. 11
found: 2026-12-26
---

## Statement

PROVED, equidistributed case. Choose distinct uniformly distributed $\xi_j\in(0,1)$, e.g. fractional parts of positive multiples of an irrational. For $1/2<t<1$ set
$$
F_t(y)=(1-t)\big(y+\sum_{\xi_j\le y}t^j\big),\quad
A=\{(x,t):F_t(\xi_j-)<x<F_t(\xi_j)\text{ for some }j\}.
$$
This bounded open set has countably infinitely many components. The infimum of $\mathcal H^1(S)$ over all $S\subset\mathbb R^2$ with $A\cup S$ connected is zero and is not attained.

## Why it works

CHECKED. The ordered jumps give disjoint open strips with continuous sides. Fill the gaps on one horizontal line. Their total length is $1-\sum_{j\ge1}(1-t)t^j=1-t$, and the whole horizontal segment now meets every strip.

Let $u(x,t)=\inf\{y:F_t(y)\ge x\}$. This collapses every strip to its label. On each slab $1/2\le t\le b<1$ the slope floor $1-b$ and uniform bound on the $t$-derivatives of the defining sums make the inverse Lipschitz. Abel summation of empirical counts gives $F_t(y)\to y$ uniformly (use monotonicity and a finite mesh after pointwise convergence). Jump lengths are at most $1-t$. Thus $u(x,1)=x$ extends continuously. Project any alleged null connector into the closed rectangle. Its image is null by countably many slabs and the identity on the top. Together with the labels this cannot be a connected set containing two distinct values.

## Limits

No global Lipschitz constant. With a continuous purely singular limiting distribution the paper obtains the opposite outcome by joining fibers on two levels (Prop. 11). I did not audit that converse in full.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A falsifier for passing from arbitrarily small errors at varying scales to one zero-error object. Check whether the inverse estimate is uniform or only holds on separate slabs. This example fails uniformity. It supplies no Wilson estimate.
