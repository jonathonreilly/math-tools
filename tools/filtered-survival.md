---
name: Dirichlet energy of a path of coisometries
does: Controls a whole sequence of state norms at energy cost proportional to the trace of the coordinate speeds.
use_when: A contraction loses one direction of covariance and a fresh coordinate exactly replaces it.
kind: multiscale
field: Gaussian processes and discrepancy
status: proved
checked: Codex checked trace summability, time-limit order and the predictor cancellation, without replaying every cutoff estimate
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026.pdf §§2, 4–5, Energy of a filtered path body, Weighted increment estimate and Uniform Gaussian survival
found: 2026-12-26
---

## Statement

**PROVED.** There are absolute $A,B,H>0$ with the following property. Let $d\ge1,n\ge0,m=d+n$ be integers, $C_t$ invertible real $d\times d$, $b_t\in\mathbb R^d$ and $C_tC_t^T+b_tb_t^T=I$ for $1\le t\le n$. Put $R_0x=x_{1:d}$ and $R_tx=C_tR_{t-1}x+b_tx_{d+t}$. Define
\[
D=\{x\in\mathbb R^m:\|x\|_\infty<B,\ \|R_tx\|_2<A\sqrt d\ (0\le t\le n)\}.
\]
For every diagonal $Q>0$, the infimum of $\int_D\nabla f^TQ\nabla f/\int_D f^2$ on nonzero $H_0^1(D)$ is at most $H\operatorname{tr}Q$. No length factor occurs in $H$.

## Why it works

**PROVED.** For dyadic $\theta$, write $X_t=R_t QR_t^T/\theta$, $F_t=R_t^Tf(X_t)R_t$, with $f=1$ on $[1,2]$, zero outside $[1/2,4]$ and linear between. Put $k_t=\operatorname{tr}\min(X_t^{1/2},X_t^{-1})$ spectrally. Split the path into contractions and PSD gains. Let $E_\theta(s,t)$ be total variation of $\operatorname{tr}h(X)$ on these substeps, where
$h'(x)=\min(\sqrt x,x^{-2})+\sqrt x/(1+x)^{3/2}$.
The paper compares endpoints through the old covariance transported to $t$, controlling new covariance by the relative Schatten estimate. For $E_\theta(s,t)$ below an absolute constant it gets
$\|(F_t-F_s)(I+Q/\theta)^{1/2}\|_{\rm HS}^2\lesssim (1+k_t)E_\theta(s,t)^{2/3}$.

**CHECKED** $\sum_\theta k_t=O(d)$ by geometric series. Likewise $\sum_\theta\theta E_\theta(0,n)=O(\operatorname{tr}Q)$ since $\sum_\theta h'(x/\theta)=O(1)$, ordered eigenvalues move in one direction per substep, and each of total trace loss and gain is bounded by $\operatorname{tr}Q$.

For stationary Gaussian Ornstein–Uhlenbeck paths with rate $Q$, chain over accumulated energy and time in rectangles of constant small energy and duration $1/\theta$. Group by dyadic $k_t$. Trace controls the mean of each supremum by $O(\sqrt{k_t})$, operator norm at most one gives summable tails by **CITED** Borell. All scale constraints on one rectangle hold with probability at least $1/2$ at a large absolute threshold. **CITED** Gaussian correlation multiplies bounds for symmetric convex path events. The resulting negative log survival up to $T$ costs $O(T\operatorname{tr}Q)+O_{Q,R,m}(1)$. Let $T\to\infty$ first and conjugate by the square root of Gaussian density, losing $\operatorname{tr}Q/2$.

## Limits

This is an **upper** bound on first Dirichlet energy. Its additive survival cost can grow with length. Reusing a coordinate destroys the covariance recursion. For unit-ball vectors $v_i$, take $b_i=\sigma v_i$, $0<\sigma<1$, $\eta_i=(1+\sqrt{1-\|b_i\|^2})^{-1}$ and $C_i=I-\eta_i b_i b_i^T$. With zero initial block, the shift $x_{d+i}=\epsilon_i+\eta_i b_i^TR_{i-1}x$ restores the signed walk exactly. For each input column the sum of squared predictor coefficients is at most $\sigma^2$ by telescoping $\|r\|^2-\|C_i r\|^2=(b_i^Tr)^2$. Imposing predictor slabs of width parameter $1/4$ on a dilation $2L D$ costs at most $(HL^{-2}+16\pi^2\sigma^2)\operatorname{tr}Q$ in total by Brownian correlation. Make this at most $10^{-4}\operatorname{tr}Q$, apply shifted rounding with clipped predictors, and the slabs make clipping inactive. Thus all signed prefixes have norm at most $2LA\sqrt d/\sigma$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a direct transfer. A long-time survival exponent discards an additive constant that can grow with the cutoff. The pressure difference sees finite-time normalization. Even for linear abelian filters this route has the same sign and cost. The separate relative gain estimate is the useful part.
