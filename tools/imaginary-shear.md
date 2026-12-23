---
name: Recovering mixed directional moments by imaginary shear
does: Detect a cross term of two sharp direction filters from three scalar families of smooth probes.
use_when: Pointwise convergence is known only on a real interval and the filters must be sharpened after taking limits.
kind: comparison
field: Homogenization and complex analysis
status: proved
checked: CHECKED here by hand, bilinear polarization, two-scale error estimate and order of limits
source: https://arxiv.org/pdf/2612.32605v1 §§3.3–3.4 pp. 7–9, equations (3.5)–(3.7)
found: 2026-12-22
---

## Statement

PROVED step of Theorem 1. On a probability space take an indicator $\chi$, $f=\mathbb E\chi$, and countably many mutually orthogonal real orthogonal projections $\Pi_j$ on $L^2$ summing to subtraction of the mean. Give them unit directions $n_j\in\mathbb R^2$. For bounded direction functions $a,b$ set
\[
 T_a=\sum_j a(n_j)\Pi_j,\quad
 \mu(a)=\sum_j a(n_j)\|\Pi_j\chi\|_2^2,\quad
 K(a,b)=\mathbb E[\chi(T_a\chi)(T_b\chi)].
\]
Use complex **bilinear** extension. For $v=e_1,e_2,e_1+e_2$ define $m_{v,s}(n)=(v\cdot n)^2/(1+2sn_1n_2)$. Suppose a sequence of convex averages of these data converges to target data of the same kind for $\mu(m_{v,s})$ and $K(m_{v,s},m_{v,s})$ for each rational $0<s<1/2$. Put $q=2n_1n_2$, $\alpha_L=(1+L^2q^2)^{-1}$, $p_L=n_1^2\alpha_L$, $r_L=n_2^2\alpha_L$. Then
\[
 \lim_{L\to\infty}\limsup_{k\to\infty}
 |\overline K_k(p_L,r_L)-K_{\rm target}(1_{n_2=0},1_{n_1=0})|=0.
\]
Here averages apply to evaluated moments, so the spaces may vary.

## Why it works

Since $\mu(1)=f(1-f)\le1/4$, $|K(a,b)|\le\sqrt{\mu(|a|^2)\mu(|b|^2)}$. On compact subsets of $|\Re s|<1$ the multipliers are uniformly bounded. The series converge there by orthogonality. Vitali and uniqueness give convergence at $iL,2iL$ for fixed $L$.

Write $\kappa_v=\Re K(m_{v,iL},m_{v,iL})$. CHECKED the real part of the multiplier is $(v\cdot n)^2\alpha_L$ and the imaginary part is $-Lq$ times that. Hence
\[
 |2K(p_L,r_L)-(\kappa_{e_1+e_2}-\kappa_{e_1}-\kappa_{e_2})|
 \le 1/(4L)+1/(16L^2)+8\mu(\alpha_L-\alpha_{2L}).
\]
Indeed $|q\alpha_L|\le1/(2L)$ controls the extra real cross terms. The three imaginary squares cost at most $6\mu((Lq\alpha_L)^2)$ and $(Lq\alpha_L)^2\le4(\alpha_L-\alpha_{2L})/3$. The last error is observable by adding the first two linear probes at the two scales. Pass to the target at fixed $L$, then use dominated convergence there. In the paper set $A_s=\left(\begin{smallmatrix}1&s\\s&1\end{smallmatrix}\right)$, take phases $A_s,A_s+\varepsilon vv^t$ with effective conductivity $\sigma^*$ and put $e=v/|v|^2$. The measured response $e^t(\sigma^*-A_s)e$ has expansion $\varepsilon f-\varepsilon^2\mu(m)+\varepsilon^3K(m,m)$ with uniform error $\le128\varepsilon^4$ for $0<\varepsilon\le1/8$ by a Neumann series, so successive coefficient limits give the hypotheses.

## Limits

This gives no stable numerical analytic continuation and no convergence of exact sharp selectors before the order of limits indicated. I did not check all details of the separate fixed-material tensor separation.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED by hand, continuing a split link translation gives a [high-spin tail for the full trace](../work/2026-12-22/b00/slice-cutoff.md). The proof uses positivity of the real-axis Fourier weights and a volume-independent bound at imaginary angles. ARGUED separately, test the two-scale difference on the transfer energy distribution. Reject a bound at fixed imaginary arguments alone. The [two-state test in coverage](../coverage/2026-12-22.md) shows that all fixed-scale differences can disappear while purity stays near one half. Low energies remain open.
- Milton’s laminate closure problems (2026-12-22) — PROVED use with the [tree barrier](tree-barrier.md). A uniform real response expansion allows extraction before the singular limit.
