---
name: Conditional entropy variance from a path posterior
does: Bound disorder fluctuations left after observing flip times by the mean quantum heat capacity.
use_when: The same log partition function supplies posterior curvature and an observable gradient.
kind: concentration
field: Quantum spin glasses
status: proved
checked: Schur complement, normalization sign and gauge averaging by hand (Codex)
source: https://hexagonmath.org/2612.08057v1 §3, Theorem 2 and Lemma 5, pp. 2 and 6–8
found: 2026-12-26
---

## Statement

PROVED. On any finite graph without pinned spins let $K=\sum_{ij}J_{ij}Z_i Z_j+\Gamma\sum_i X_i$ with Pauli matrices, independent standard Gaussian bonds, $\Gamma\ge0$, $0<\beta<\infty$, $\rho=e^{\beta K}/Z$ normalized by its trace. Write $S=-\mathrm{tr}(\rho\log\rho)$, $C=\beta^2\mathrm{Var}_\rho K$. Given the bonds draw a spin loop starting at $z$ with ordered site flips $F$ in $(0,\beta)$, even counts per site, density
\[
 Z^{-1}\Gamma^{|F|}\exp(J\cdot\ell),\qquad
 \ell_{ij}=\int_0^\beta z_i(t)z_j(t)\,dt
\]
against counting on starts and site sequences and Lebesgue on ordered times. Then $\mathbb E\mathrm{Var}(S\mid F)\le\mathbb E C$. At $\Gamma=0$ this bounds the full variance.

## Why it works

CHECKED. Conditional on the full path the negative log density has Hessian $I+M$ with $M=\nabla^2\log Z$. In the centered Duhamel product $\int_0^1\mathrm{tr}(\rho^t A_c\rho^{1-t} B_c)\,dt$, the Gram matrix of $\beta Z_i Z_j$ and $-\beta K$ has blocks $M,\nabla S,C$. The Schur complement after adding $I$ bounds $\nabla S^T(I+M)^{-1}\nabla S$ by $C$. Apply Brascamp–Lieb (CITED). Flipping each initial spin and its incident bond signs preserves $S,F$ and the joint law. Thus $z$ is independent of $(S,F)$, allowing it to be dropped.

## Limits

PROVED counterexample in §2. On an open chain of $m+1$ sites with $\mu=\mathbb E\log(|J|/\Gamma)>0$, fixed $\Gamma>0$, at $\beta=e^{m\mu}/\Gamma$ entropy variance tends to $(\log2)^2/4$ while mean capacity is of order $m^{-1/2}$. Conditioning can hide the entire effect. I did not check the triangle extension.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. For a Gaussian source inserted on a cut, the posterior Hessian would include the cut covariance. First test the variance of the conditional mean, which this method leaves free. No control for deterministic Wilson couplings seen.
