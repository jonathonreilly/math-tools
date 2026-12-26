---
name: Order-constrained spectral projection with interval damping
does: Approximate a function on a probe spectrum while preserving its Taylor data and bounding excursions between nodes.
use_when: A polynomial time step fits the initial data exceptionally well but may amplify unobserved modes.
kind: bound
field: Numerical analysis
status: proved
checked: CHECKED the two orthogonal errors, penalty comparison and a missed-eigenspace example.
source: https://arxiv.org/pdf/2612.40332v1 §§3–4, Theorems 3.1–3.5 and 4.1–4.2, pp. 5–9
found: 2026-12-26
---

## Statement

**PROVED.** Take a real symmetric matrix with spectrum in $[-\Lambda,0]$, $\Lambda>0$, step $h>0$, unit probe $v$ and its $m$-node Gauss spectral measure $\mu$ for $hA$ (positive weights, distinct nodes, exact through $2m-1$). Put $I=[-h\Lambda,0]$. For real continuous $f$ with derivatives through $p$ at zero, $0\le p\le s<m$, minimize
\[
 E(P)+\eta S(P)=\int |P-f|^2\,d\mu+\eta\int |P|^2\,d\sigma
\]
over polynomials of degree at most $s$ with $P^{(j)}(0)=f^{(j)}(0)$ for $0\le j\le p$. Here $\eta\ge0$ and $\sigma$ is arcsine probability on $I$. Let $\hat c_k$ be the coefficients of the data in the degree-ordered $\mu$-orthonormal basis $\pi_0,\dots,\pi_{m-1}$, $C_{jk}=\pi_k^{(j)}(0)$ for $k\le s$, $d_j=f^{(j)}(0)$, $b=C\hat c_{0:s}-d$. The unique minimizer $R_\eta$ satisfies
\[
 E(R_0)=\sum_{k>s}\hat c_k^2+b^t(CC^t)^{-1}b,\quad
 \|R_\eta\|_{\infty,I}^2\le (2s+1)\inf_Q\{E(Q)/\eta+S(Q)\}\quad(\eta>0),
\]
where $Q$ obeys the same constraints. $E$ increases weakly and $S$ decreases weakly with $\eta$.

## Why it works

**CHECKED.** Monomials give independent jets. Remove the tail then subtract $C^t(CC^t)^{-1}b$ in the retained coordinates. These corrections are orthogonal. Add the two optimality inequalities at different penalties to get monotonicity. In the shifted Chebyshev basis the squared evaluation norm is at most $1+2s$, giving the second bound. For any fixed $P$ the true squared probe error differs from $E(P)$ by at most twice the best uniform degree-$2m-1$ error for $|f-P|^2$, by moment matching.

## Limits

An interval bound can exceed one. Neither contractivity nor monotonicity of the sup norm follows. For another unit vector $b'$ the true norm error costs at most a factor $\max_j\|\Pi_j b'\|/\|\Pi_jv\|$ if every eigenspace used by $b'$ is seen by $v$. Numerical stability of the implementation was not checked.

## Tried on

- **CHECKED — Yang–Mills (2026-12-26).** Failed as a way to pass from one scalar probe to a full spectral bound. With $h=1$, $A=\operatorname{diag}(0,-1)$, $v=e_1$, $f=\exp$ and $s=p=0$, error on the probe is zero while the error on $e_2$ is $1-e^{-1}$. Multiplicity can grow without changing any probe moment.
