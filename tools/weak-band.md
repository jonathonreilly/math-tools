---
name: Polynomial depth needed to see a weak spectral component
does: Compute the degree threshold at which a small separated component can carry most of a normalized polynomial state.
use_when: A finite moment or Krylov calculation is being used to exclude spectral weight in an apparent gap.
kind: counterexample
field: Approximation theory
status: proved
checked: CHECKED by hand, with the point-mass quotient bound in ../work/Checks.lean.
source: https://arxiv.org/pdf/2612.37196v1 Prop. 2(c), p. 8 and Appendix B, pp. 36–38
found: 2026-12-28
---

## Statement

PROVED. Let $\mu_0,\mu_F$ be probabilities with compact real supports $E,F$ at positive distance. Let $E$ have positive logarithmic capacity and continuous Green function $g_E$ with pole at infinity, vanishing on $E$ and asymptotic to $\log|z|-\log\mathrm{cap}(E)$. Assume $\mu_0$ regular, i.e. the positive leading coefficients of its orthonormal polynomials have $n$th roots tending to $1/\mathrm{cap}(E)$. Set $\mu_\eta=(1-\eta)\mu_0+\eta\mu_F$, $0<\eta<1$, $g_*=\max_F g_E$ and $n_*=\log(1/\eta)/(2g_*)$.
$$S_n=\sup_{\deg p\le n,\ \|p\|_{\mu_\eta}=1}\eta\|p\|_{\mu_F}^2$$
uses $L^2$ norms. For fixed $0<\theta<1$, as $\eta\downarrow0$, $S_n\to0$ for $n\le(1-\theta)n_*$ and $S_n\to1$ for $n\ge(1+\theta)n_*$.

## Why it works

CHECKED. With $p_j$ orthonormal for $\mu_0$, let $M_{ij}=\eta\int p_ip_j\,d\mu_F/(1-\eta)$ for $0\le i,j\le n$. The quotient is $\|M\|/(1+\|M\|)$. For a single atom $z$, $\|M\|=\eta\sum_j p_j(z)^2/(1-\eta)$ exactly. For this case write $U$ for the squared coefficient norm, $V=\sum_j p_j(z)^2$, $W$ for evaluation. [Lean](../work/2026-12-23/b17/Checks.lean) checks $W^2\le UV$ for arbitrary finite coefficient lists and the resulting upper bound on $\eta W^2/((1-\eta)U+\eta W^2)$ after clearing denominators. Choosing coefficients $p_j(z)$ attains it. CITED regularity bounds $|p_j|$ on $F$ by $C_\epsilon e^{j(g_*+\epsilon)}$. Conversely put roots at equilibrium quantiles on $E$ and normalize in sup norm there. Truncating the logarithmic singularity gives a degree-$k$ polynomial growing at least as $e^{k(g_*-\epsilon)}$ on a fixed neighborhood in $F$ of positive mass. Raise it to $\lfloor n/k\rfloor$. Choosing $\epsilon<g_*\theta/(1+\theta)$ gives both margins.

## Limits

This maximizes over all degree-limited states, with no claim about a specific iterative algorithm. The supports stay fixed while the weight varies. I did not verify every Jacobi coefficient or time-window estimate in Appendix B.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Worth testing against gap claims based on finitely many Wilson correlators. Add an isolated transfer eigenvalue above the proposed excited band with overlap $\eta$. If no lower overlap bound survives the cutoff, fixed depth cannot exclude it. A full trace counts multiplicities without this probe-weight ambiguity. The [matched transfer pair](matched-transfer.md) strengthens the test to identical finite histories. This is a falsifier only.
