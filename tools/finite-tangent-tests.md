---
name: Finite tangent tests for a matrix inverse problem
does: Certify a global inverse bound and convex recovery on an n-dimensional box with n one-dimensional grids.
use_when: A matrix forward map is decreasing and convex in Loewner order but global injectivity is hard to verify.
kind: computation-to-proof
field: Inverse problems
status: proved
checked: CHECKED by hand the abstract order argument, off-box grid and factor n minus one. No electrode simulation or continuum approximation replay.
source: https://arxiv.org/pdf/2612.40032 §§2.4–2.5 and §3.4, (3.15)–(3.19), Lemma 3.8 and Corollary 3.10, pp. 7–8 and 14–16
found: 2026-12-26
---

## Statement

PROVED for the electrode map. CHECKED abstract version. For $n\ge2$, $0<a<b$, let $F$ be differentiable into self-adjoint matrices, Loewner convex and coordinatewise Loewner decreasing on the positive orthant. Use operator norm. Put $t=\rho a$, $0<\rho\le1/n$, $0<\Delta<t$, $N=\lceil(b-a)/\Delta\rceil$. For unit coordinate vectors $e_j$ and all-ones vector $\mathbf1$ set
$$q_j=(n-1)(\mathbf1-e_j)-e_j,\quad
 z_{jk}=a\mathbf1-tq_j+(k-1)\Delta e_j,\quad
 d_j=q_j+\frac{b-a}t(\mathbf1-e_j)+\frac{\Delta}t e_j.$$
If $\lambda=\min_{j,1\le k\le N}\lambda_{\max}(F'(z_{jk})d_j)>0$, then on $[a,b]^n$,
$$\|x-y\|_\infty\le(n-1)\|F(x)-F(y)\|/\lambda.$$
Given $\|Y-F(x_*)\|\le\delta$ for self-adjoint $Y$ and $x_*$ in the box, minimize $\sum x_i$ there subject to $F(x)\preceq Y+\delta I$. Every minimizer is within $2(n-1)\delta/\lambda$ of $x_*$ in max norm. In particular recovery is unique for exact data.

## Why it works

CHECKED. For given $x,j$ bracket $x_j$ by the $k$th grid cell starting at $a+(k-1)\Delta$. Then $q_j\le h=(x-z_{jk})/t\le d_j$. Order of derivatives **in the direction** and convex tangent inequalities yield
$$F'(x)q_j\succeq F'(x)h\succeq (F(x)-F(z_{jk}))/t
\succeq F'(z_{jk})h\succeq F'(z_{jk})d_j.$$
For $v\ne0$ with $\sum v_i\le0$ take $v_j=-s$ minimal. Then $v\le s q_j$ and $\|v\|_\infty\le(n-1)s$. Hence the top eigenvalue of $F(x+v)-F(x)$ is at least $\lambda\|v\|_\infty/(n-1)$ for endpoints in the box. Orient any pair by the sums. For recovery the true point is feasible, so a minimizer has smaller or equal sum and its matrix difference from truth is bounded above by $2\delta I$.

## Limits

The grid points can lie outside the box. Positivity must be certified, not inferred from a floating-point plot. The condition is sufficient. The paper separately obtains a continuum margin by localized potentials and transfers it to fine arrays.

## Tried on

- Yang–Mills (2026-12-26). CHECKED, failed for a fixed number of cells. Each log partition function is convex, but their signed difference has no automatic order. Bracketing the increments separately costs at least $D^4h^2/[100000N(b+h)^2]$ for a shift $h>0$ from coupling $b\ge1$ on any $N$-cell grid, $D\ge3$. See the [proof and paired alternative](../coverage/2026-12-25.md) for isotropic SU(2). This tests only the tangent device.
- Calderón inverse problem (2026-12-26). PROVED application to finitely parametrized inclusions when the tests pass. Extending to rough unknown coefficients would require control of $\lambda/(n-1)$ under refinement.
