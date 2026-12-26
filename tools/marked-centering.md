---
name: Exact centering through a coupled marked process
does: Transfer a multitime Gaussian limit from a tractable dynamics to one sharing the same particles with a quantitative error threshold for centering.
use_when: Trajectories agree with high probability while the centering error is amplified by a growing particle count.
kind: concentration
field: Kinetic theory
status: proved
checked: CHECKED by Codex by deriving the diagonal variance, the transfer exponent and a critical-rate counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hard-sphere-fluctuations-on-the-regular-Boltzmann-lifespan-September-23-2026/paper.pdf §5.1, connected bounds, §§6.1 and 6.5, marks and cumulants, §8, transfer of centering
found: 2026-12-22
---

## Statement

PROVED as the last step of the paper. Let $\mu=\varepsilon^{-2}\to\infty$. Two processes share a random preserved count $N$ and coincide outside an event of probability $O(\varepsilon^{1+\eta})$ with $\eta>0$. Assume $\sup_\varepsilon E(N/\mu)^p<\infty$ for some $p>(1+\eta)/\eta$. On each path accumulate a real mark $y_i=\sum_j\phi_j(z_i(t_j))$ for a fixed finite list of bounded tests. Write $S=\sum_i y_i$.

For the auxiliary process assume moments of all orders. Define $c_h$ by the formal expansion
$$
 \log E\prod_i(1+g(\xi_i))=\sum_{h\ge1}\mu^h c_h(g^{\otimes h})/h!,
$$
where $\xi_i$ includes the final mark. Suppose $\|c_h\|_{\rm TV}=O_h(\mu^{1-h})$ for each fixed $h$ and $c_1(y^2)+\mu c_2(y\otimes y)\to V$. Then $(S-ES)/\sqrt\mu$ tends to $\mathcal N(0,V)$ for both laws with their own means. The auxiliary moments converge too. Apply to all linear combinations for a vector limit with a common limiting covariance.

## Why it works

Insert $g=e^{ty}-1$ and differentiate formally. Each partition $\pi$ of $[k]$ contributes $\mu^{|\pi|}c_{|\pi|}(\bigotimes_{B\in\pi}y^{|B|})=O_k(\mu)$ to the ordinary cumulant. The one-block partition contributes the indispensable same-particle term to the variance. Higher normalized cumulants vanish and Gaussian moments determine the law. Keep one auxiliary law for all orders. With $|y|\le M$, the difference of means divided by $\sqrt\mu$ is bounded by $2M\sqrt\mu\|N/\mu\|_p\,\Pr(\mathrm{error})^{1-1/p}$. Its exponent in $\varepsilon$ is $-1+(1+\eta)(1-1/p)>0$. The random difference already vanishes in probability.

## Limits

CHECKED. For integral $\mu$, let $N=\mu$, auxiliary marks zero and all true marks equal one on a common event of probability $\varepsilon$, zero otherwise. The shift of the normalized mean is exactly 1. Mere agreement in probability misses it. High moments on the true process do not follow from the transfer. The paper's estimates providing the coupling and cumulants are separate proof obligations.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use for the logarithm of a partition function. Test any truncation proposed for a centered extensive statistic by multiplying the discarded probability to the Hölder power by the fluctuation scale. For reweighted partition functions even a small ordinary probability may carry large relative weight.
