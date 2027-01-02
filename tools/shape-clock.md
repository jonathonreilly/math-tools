---
name: An additive clock for nonstationary branching compositions
does: Turn generation-specific power corrections into survival and conditional size asymptotics.
use_when: Nonidentical generating functions have a common nonlinear exponent but their means range over many scales.
kind: multiscale
field: Branching processes
status: proved
checked: CHECKED by Codex by telescoping the inverse powers, bounding the terminal block and correcting an argument in the printed comparison.
source: https://arxiv.org/pdf/2612.36033v1 Theorem 1, pp. 3–4, Lemmas 2 and 5–7, pp. 12–19, counterexample §2.5
found: 2026-12-26
---

## Statement

PROVED. Start with one particle. In generation $i$ each parent reproduces independently with pgf
$$f_i(1-u)=1-m_i u+C_i u^{1+\alpha}\ell_i(u)\quad (0<u\le1),$$
where $0<m_i=f_i'(1)<\infty$, $C_i>0$, $0<\alpha\le1$ is common, $\ell_i>0$, $\ell_i(1)=1$ and $\ell_i(0+)=\ell_i(0)\in(0,\infty)$. Require
$\sup_i|\ell_i(u/(1+m_i))/\ell_i(0)-1|\to0$ as $u\downarrow0$.
Write $\mu_i=\prod_{j\le i}m_j$, $\mu_0=1$, $a_i=\alpha C_i\ell_i(0)/m_i^{1+\alpha}$,
$$S_n=\sum_{i=1}^n a_i/\mu_{i-1}^\alpha,\qquad d_n=\mu_n S_n^{1/\alpha}.$$
Extinction probability tending to one together with conditional mean tending to infinity is equivalent to $S_n,d_n\to\infty$. Then $\Pr(Z_n>0)\sim S_n^{-1/\alpha}$, and the limiting Laplace transform of $Z_n/d_n$ given survival at $\lambda>0$ is $1-(1+\lambda^{-\alpha})^{-1/\alpha}$.

## Why it works

CHECKED. Define $g_i(s)=(1-f_i(s))^{-\alpha}-[m_i(1-s)]^{-\alpha}$, $F_{i,n}=f_{i+1}\circ\cdots\circ f_n$. Then
$$(1-F_{0,n}(s))^{-\alpha}=[\mu_n(1-s)]^{-\alpha}
+\sum_i g_i(F_{i,n}(s))/\mu_{i-1}^\alpha.$$
PROVED. The one-step ratios $g_i/a_i$ stay between positive constants and approach one uniformly within $\delta/(1+m_i)$ of one as $\delta\downarrow0$. Stop at the first $r$ with $1-F_{r,n}(0)\ge\delta/(1+m_r)$. The remaining clock is bounded by a constant depending on $\delta$ times $\mu_{r-1}^{-\alpha}+\mu_r^{-\alpha}$ by telescoping the suffix and using $1-f_r(1-\delta/(1+m_r))\ge m_r\delta/(2(1+m_r))$. CHECKED. This is $o(S_n)$ since $\mu_j^{-\alpha}/S_j=d_j^{-\alpha}\to0$ and a fixed initial segment is negligible. Evaluate at zero and $e^{-\lambda/d_n}$.

## Limits

CHECKED. On p. 16 the displayed lower bound in the large-mean case uses $x_n(\theta_nu_1)$ where (22) requires $x_n(1-\theta_nu_1)$. With the latter argument (29) gives the needed half bound directly. I did not verify all constants in Lemma 5. PROVED. §2.5 exhibits nonextinction with divergent clocks if convergence is only pointwise.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested for a proposed scalar recursion between scales. First test whether normalized remainder control is uniform in the scale index. A pointwise perturbation expansion is insufficient. No positive branching recursion for Wilson pressure is supplied.
