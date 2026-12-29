---
name: Uniform attraction gives a common halving time on polyhedra
does: Converts a qualitative stability hypothesis into a noisy stationary bound and tests its failure under pointwise convergence.
use_when: Dynamics are affine on finitely many pieces and the limit lies on a switching surface.
kind: concentration
field: Stochastic control
status: proved
checked: CHECKED by Codex — scaling, noise summation and unstable example by hand
source: https://hexagonmath.org/2612.09713v1 §§2–3, common halving time and the unstable four-state example
found: 2026-12-28
---

## Statement

PROVED. Let $F$ be a continuous self-map of a compact simplex, affine on each member of a finite covering by closed convex polyhedra. Suppose $F(p)=p$ and $\sup_m\|F^k(m)-p\|\to0$ for a fixed norm. Then some $h\ge1$ satisfies $\|F^h(m)-p\|\le\|m-p\|/2$ everywhere.

CHECKED consequence as used in the paper. Suppose a stationary process in the simplex satisfies $\|M_{t+1}-F(M_t)\|\le b+Z_t/\sqrt N$ with $b\ge0$, $N\ge1$, $Z_t\ge0$ and $\sup_t\mathbb E e^{cZ_t^2}\le C$ for $c>0$. With $L$ a Lipschitz constant and $D=\sum_{j=0}^{h-1}L^j$,
$$\Pr(\|M_0-p\|>2Db+u)\le C e^{-cNu^2/(4D^2)}\quad(u\ge0).$$

## Why it works

CHECKED. Near $p$ every active cell contains $p$, hence the map scales radially there. Uniform attraction plus continuity of finitely many early iterates gives stability. Pick $r>0$ small enough that each feasible ray reaches $r$ and all such starts stay in the radial region. Map the entire simplex inside $r/2$, then scale boundary orbits inward. For noise iterate blocks, with total coefficients at most $2D$. Jensen on the exponential square, padding with a zero, needs no independence. The initial error vanishes.

PROVED counterexample mechanism. In the source use $x=7/48-m_1$, $y=m_2+m_3-1/12$ with proportions $m$ after splitting the middle group in ratio $1:7$. Set $u=\min(x_+,(y+1/12)/8)$. Then $x'=3x/4-3y/16+3u/4,\ y'=3y/4+3u/4$. The ray $y=2x$ grows by $9/8$ until $x=1/72$. Yet on a nonnegative run eliminating the $y$ sum gives $\sum x=(3/4)\sum u+O(1)$, hence bounded sum since $u\le x$. Once a nonnegative run crosses to negative, $y$ is positive so no return is possible. Negative runs use a stable triangular matrix. All starts converge despite arbitrary delays.

## Limits

Neither pointwise attraction nor bounded total excursion implies uniform attraction. Constants can grow exponentially with the halving time. The stochastic lower bound and policy optimization were not rechecked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open for an exact finite-dimensional blocking map only. Check a single unstable ray at a switching wall, then test whether the same $h,L$ work for every cutoff. An approximate closure needs its accumulated error included.
