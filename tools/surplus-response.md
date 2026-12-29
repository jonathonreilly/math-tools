---
name: A constant-score action implemented by surplus reweighting
does: Adds a continuous fallback to a best-response fixed point and controls its sampled error independently of the action count.
use_when: You have a security distribution and must control every supported action after sampling.
kind: construction
field: Algorithmic game theory
status: proved
checked: CHECKED by Codex — verified support implications, expected TV and the quadratic shortfall estimate.
source: https://hexagonmath.org/2612.09624v1 §2, redistribution, and §3, auxiliary fixed point and sampling
found: 2026-12-28
---

## Statement

PROVED. Let $R,C\in[0,1]^{m\times n}$, $w$ a row probability vector securing $w^TRy\ge g+\tau$ for every column distribution $y$, $\tau>0$. Fix a score $v$. Put $z_i(y)=w_i[R_i y-g]_+/\sum_j w_j[R_j y-g]_+$. There exist distributions $x,p,y$ and $0\le\beta\le1$ with $x=(1-\beta)z(y)+\beta p$, $y$ supported on best replies to $x$ for $C$, and
* if $\beta>0$, $p$ is supported on best replies to $y$ with value at least $v$,
* if $\beta<1$, the best row payoff is at most $v$.

For the empirical $Q$ from $k\ge1$ independent draws from any $y$,
$$E\,d_{\rm TV}(z(Q),z(y))\le(2\tau\sqrt k)^{-1},\qquad E\sum_i z_i(Q)[g-R_i y]_+\le(16\tau k)^{-1}.$$

## Why it works

Give a new action score $v$ but implement its mass by $z(y)$. The denominator is at least $\tau$, so both maximizer-face correspondences have closed graph and nonempty compact convex values. CITED Kakutani on the product of the enlarged row simplex and column simplex. CHECKED. Normalize two nonnegative vectors of mass at least $\tau$ at TV cost at most their $\ell^1$ difference divided by $\tau$. The expected weighted absolute error is at most $1/(2\sqrt k)$. For shortfall, the two opposite positive parts have product at most $(R_i(Q-y))^2/4$. Sum with $w_i$ before bounding variances.

## Limits

A small average shortfall alone cannot certify support. The source enumerates samples and solves linear programs, trimming rows that exceed the error budget. Its two classes of idealized row bounds meet at $4/9$ by mixing $1/3$ original with $2/3$ empirical play. I did not audit every feasibility or bit bound.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen without a compact game reformulation and a security margin independent of the cutoff.
- Approximation of bimatrix Nash equilibria (2026-12-28) — ARGUED. The constant-degree sampling gain bears on the search for a polynomial-time approximation scheme. The fallback and trimming still incur a fixed regret.
