---
name: Annealing schedules from stationary score variance
does: Allocate annealing steps by the long-run variance of the score and quantify the penalty of any other density.
use_when: One inhomogeneous trajectory estimates a log normalizer and mixing changes along the path.
kind: bound
field: Monte Carlo probability
status: proved
checked: CHECKED by scan author by a finite-state specialization, change of variables and exact chi-square identity by hand.
source: https://arxiv.org/pdf/2612.40430v1 Algorithm 1 p. 5, Theorems 3.7 and 4.2 pp. 9, 19, proofs pp. 44–46, 80
found: 2026-12-26
---

## Statement

PROVED, stated for a bounded special case. On a finite set take strictly positive unnormalized weights $\gamma_b(x)$, $0\le b\le1$, with $\log\gamma$ continuously differentiable and derivative $S_b$ Lipschitz in $b$. Let $K_b$ preserve $\pi_b=\gamma_b/Z_b$. For an increasing $C^{1,1}$ bijection $\phi$ of $[0,1]$ with $\phi'>0$, set $b_t=\phi(t/T)$, $Y_0\sim\pi_0$ and transition into time $t$ by $K_{b_t}$. The following two assumptions control the error from freezing the chain and its dependence over time.

1. Each fixed-length stationary window law at $b$ is continuous in total variation. The corresponding windows of $Y$ starting at $t$ are uniformly $o(1)$ from those at $b_t$ as $T\to\infty$, with one-point error $o(T^{-1/2})$.
2. For every lag $j$, uniformly in valid $T,t$, the mean TV distance of the law of $Y_{t+j}$ conditional on $Y_t$ from its marginal is at most $C\rho^j$, $\rho<1$. Assume also uniform absolute summability of the stationary score covariances.

Then $\sqrt T(\sum_{t<T}\log(\gamma_{b_{t+1}}/\gamma_{b_t})(Y_t)-\log(Z_1/Z_0))$ tends in law to a centered normal with variance
\[
 V(\ell)=\int_0^1 v(b)/\ell(b)\,db,\quad \ell=(\phi^{-1})',
\quad v(b)=\mathrm{Var}_{\pi_b} S_b+2\sum_{j\ge1}\mathrm{Cov}_{\pi_b}(S_b(X_0),S_b(X_j))
\]
for the stationary $K_b$ chain $X$. If $v$ is positive Lipschitz, $\ell_*=\sqrt v/\int\sqrt v$ is admissible and $V(\ell)=(\int\sqrt v)^2(1+\int(\ell_*-\ell)^2/\ell)$.

## Why it works

PROVED with CITED locally stationary array CLT (Truquet). Approximate each log increment by $\phi'(t/T)S_{b_t}(Y_t)/T$ with $O(T^{-2})$ error. Centering by the stationary mean costs $o(T^{-1/2})$ in the average, and integrating that mean gives the log ratio. CHECKED. The CLT integrand is $\phi'^2v(\phi)$, so changing variables leaves just one inverse density. Expand $\ell_*^2/\ell$ about $\ell$ and use both normalizations.

## Limits

The one-step AR correlation proxy is tested, with no exact optimization guarantee. Frozen chains with slow modes can make this arbitrarily costly. The array CLT, unbounded-state extension and empirical claims were not independently verified.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Interpolate by reconnecting sixteen small tori to a double torus. First check if $\int\sqrt v$ stays bounded even with exact independent transitions. [A conditional two-link test](../work/2026-12-25/b08/seam.md) gives a negative answer for the raw linear interpolation. The schedule remains useful for finite-size diagnostics, without proving any gap.
