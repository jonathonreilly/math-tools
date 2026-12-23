---
name: Collision to uniform color dominance
does: Collisions in a fixed window and a shattering bound force nearly monochromatic affine lines and subspaces.
use_when: A small-window pigeonhole fact is available but there is no bound on the total palette.
kind: concentration
field: Finite geometry and model theory
status: proved
checked: Distinct-pair sampling, independent affine tests and dimension-free lifting by Codex (hand check)
source: https://hexagonmath.org/2612.05815v2 §4, Lemmas 4.1–4.3, pp. 7–8
found: 2026-12-22
---

## Statement

PROVED, abstracted. Let $D\subset F$ be finite fields of sizes $s\ge2,Q\ge2s$, and color a vector space over $F$. On each line $x+Fy$, $y\ne0$, suppose a uniform affine copy $x+(t+rD)y$ with $r\ne0$ has a color collision with probability at least $1/2$. Write $\chi$ for the coloring. Suppose for a fixed integer $k\ge1$ no $k$ tests $z\mapsto[\chi(A_i+zB_i)=h_i]$ on $F$ jointly attain every binary pattern. If $0<\delta<1/4$, $\gamma=\min((2s^2)^{-1},\delta)$ and $Q\gamma^k>2^k$, every affine line has a color missing at most fraction $\delta$. Every finite-dimensional subspace has one missing at most $2\delta$.

## Why it works

CHECKED. Two distinct sampled points are uniform without replacement, so their collision probability is at most the largest color density. A union bound gives density at least $1/(2s^2)$. If the complement exceeds $\delta$, take $k$ independent random affine maps of $F$, this time **allowing zero slopes**. At distinct inputs each map has independent values, by the invertible two-point evaluation matrix. A fixed pattern count has mean at least $Q\gamma^k$ and variance at most its mean. Sum the Chebyshev missing probabilities over all patterns for a contradiction.

For a fixed shift $b$ in a subspace compare colors at $u+tb,u+(t+1)b$ with a line majority. Average uniform $u,t$ to obtain shift disagreement at most $2\delta$, then average $b$ for two independent points. Some color has the required mass.

## Limits

NIP in the paper excludes these patterns for an appropriate fixed formula. Injective affine maps are needed in the first step, whereas requiring nonzero slopes in the second loses exact independence. I did not check the formal code.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. A finite alphabet alone does not bound shattering in the required way. A discretized gauge application must first provide that uniform bound and the affine action.
