---
name: Parity blocks with invisible local noise correlations
does: Construct noise with independent proper marginals and a conditional reset floor that stays far from every fixed product noise factor.
use_when: A local-to-global claim tries to extract independent terminal noise from conditional probabilities or bounded-size marginals.
kind: counterexample
field: Quantum channels
status: proved
checked: CHECKED by Codex (diagonalizing the two Choi terms, checking the witness sign and bounding the repeated-block error).
source: https://hexagonmath.org/2612.07494v1 §6 and Appendix D, parity factorization and Choi test
found: 2026-12-27
---

## Statement

PROVED. On $d$-dimensional sites, $d\ge2$, write $E(X)=\operatorname{Tr}(X)I/d$, $\mathcal D_q=(1-q)\mathrm{id}+qE$, $0\le q\le1$. For odd $\ell\ge1$, $0<\theta<1$, reset exactly the sites with $r_i=1$ under the law
$$\Pr(r)=2^{-\ell}(1+\theta(-1)^{\sum_i r_i}),\qquad r\in\{0,1\}^\ell.$$
Call the channel $\mathcal C_{\ell,\theta}$. Every proper marginal of the bits is independent fair and every conditional probability of a reset given the other bits is at least $(1-\theta)/2$. Yet
$$
\mathcal C_{\ell,\theta}=\mathcal D_q^{\otimes\ell}\circ\mathcal R
\quad\text{for a channel }\mathcal R
\quad\Longleftrightarrow\quad q\le (1-\theta^{1/\ell})/2.
$$
The full diamond norm of its difference from $\mathcal D_{1/2}^{\otimes\ell}$ is $\theta(1-d^{-2})^\ell$.

Take $\ell$ the largest odd integer $\le\sqrt{\log N}$, $k=\lfloor N/\ell\rfloor$, use $k$ independent such blocks and independent half resets on leftovers. Call the resulting channel $\mathcal N_N$. For every fixed $q>0$ in the stated range,
$$
\inf_{\mathcal R_N\ {\rm channel}}\tfrac12\|\mathcal N_N-\mathcal D_q^{\otimes N}\circ\mathcal R_N\|_\diamond\longrightarrow1 .
$$

## Why it works

CHECKED. Summing over one bit annihilates the parity term. For $q<1$ the only residual is the linear inverse applied to the channel. With $\Omega$ the normalized maximally entangled projector of one pair its normalized Choi matrix is
$$
\frac{[\Omega+(1-2q)I/d^2]^{\otimes\ell}+\theta[\Omega-I/d^2]^{\otimes\ell}}{[2(1-q)]^\ell}.
$$
For $u=1-2q>0$ an odd number $j$ of factors orthogonal to $\Omega$ requires $u^j[(d^2+u)/(d^2-1)]^{\ell-j}\ge\theta$ and even $j$ is harmless. The tight case is $j=\ell$, which also excludes $u\le0$. Full reset at $q=1$ is constant. For the single-block distance the difference map is $\theta 2^{-\ell}(\mathrm{id}-E)^{\otimes\ell}$. Averaging the $d^2$ Weyl conjugations gives $E$, and a maximally entangled input makes the corresponding pure Choi states orthogonal, saturating the sum of absolute coefficients.

PROVED amplification. For $0<q<1/2$ put $c=1-d^{-2}$ and $B=(I-\Omega-qcI)/(1-qc)$. This contraction has positive adjoint image $(1-q)(I-\Omega)/(1-qc)$ under a terminal reset on the output side. The block observable $B^{\otimes\ell}$ on the target Choi state has mean
$$-\epsilon_\ell=-[c/(2(1-qc))]^\ell[\theta-(1-2q)^\ell].$$
It is eventually negative. Threshold the sum over blocks at $-k\epsilon_\ell/2$. The [operator tail bound](conditional-hoeffding.md) for competitors and ordinary Hoeffding for the independent target give errors at most $e^{-k\epsilon_\ell^2/8}$ each. Since $\log(k\epsilon_\ell^2)=\log N-O(\sqrt{\log N}+\log\log N)$ these vanish. Larger $q$ factor through a fixed smaller positive $q$.

## Limits

CHECKED. Growing block length is essential to hide the discrepancy from every fixed marginal. This sequence does not specify a stationary infinite-volume law. Exact nonfactorization of one block alone is compatible with exponentially small distance.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, use as a negative control. Replace a proposed ensemble of local centre signs on a winding sheet by these parity blocks. If a claimed global product component uses only proper marginals and a conditional floor, it must survive this example and fails in that generality. The example is not a Wilson measure. The extra information needed might be a bound on the actual global winding sectors.
