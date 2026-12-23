---
name: Common convex tails via exponential damping
does: A single sequence of finite convex averages gives simultaneous almost sure limits of countably many nonnegative arrays.
use_when: Different coordinates obey eventual linear identities that separate subsequence choices would lose.
kind: local-to-global
field: Functional analysis and probability
status: proved
checked: Midpoint identity and inversion on bounded sets by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §9, proof of Theorem 1.8, p. 64
found: 2026-12-22
---

## Statement

PROVED in the dyadic application. CHECKED abstract form. Let $X_n=(X_{ni})_{i\ge1}$ be nonnegative finite random variables on a probability space. For each fixed $i$ suppose all finite convex combinations of $\{X_{ni}:n\ge n_i\}$ are bounded in probability uniformly over the combination. There are deterministic finite convex combinations $Y_j\in\mathrm{conv}\{X_n:n\ge j\}$ using the same weights across coordinates, converging coordinatewise almost surely to finite limits. Any countable collection of eventual finite linear identities passes to the limits.

## Why it works

CHECKED. Minimize $\Phi(x)=\sum_{i\ge1}2^{-i}E e^{-x_i}$ over each convex tail within $1/j$, obtaining $x_j$. The infima $a_j$ increase to a finite limit. For $k\ge j$ the midpoint is in the earlier tail, hence
$$\tfrac12\sum_i2^{-i} E(e^{-x_{ji}/2}-e^{-x_{ki}/2})^2\le(a_k-a_j)/2+1/j.$$
Invert on $[0,H]$ at Lipschitz cost $2e^{H/2}$, using uniform tail tightness to obtain convergence in probability. Choose a common almost surely convergent subsequence by diagonal summable errors and relabel.

## Limits

Uniform tightness is required for the convex hull. Expectation identities need additional uniform integrability. The application first gets it for transformed square functions by a separate disjoint-set argument.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as a limit diagnostic. Convexly average a countable hierarchy of positive observables only after a common probability space and convex tightness are established. Test a mixture of two phases with different one-point functions. Its persistent covariance kills a naive transfer of clustering. This cannot identify a single gapped vacuum.
