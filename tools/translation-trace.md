---
name: A trace bound independent of exponential frequencies
does: Controls point evaluation of an exponential polynomial by local absolute mass without a minimum frequency spacing.
use_when: A differentiated interpolation error lies in a small translation-invariant space with nearly colliding exponents.
kind: bound
field: Approximation theory
status: proved
checked: CHECKED by Codex — verified the trace, the rank and a direct local derivative bound.
source: https://hexagonmath.org/2612.09622v1 Appendix A, interpolation at occupied sites, derivative estimate
found: 2026-12-28
---

## Statement

PROVED. For $P(x)=\sum_j p_j(x)e^{\lambda_j x}$ with real polynomial coefficients, distinct real exponents and $n=\sum_{p_j\ne0}(1+\deg p_j)$,
$$\delta|P(x_0)|\le n\int_{x_0-\delta}^{x_0+\delta}|P(x)|\,dx,\qquad\delta>0.$$
For $H\in C^1$ and continuous $b$ on $J=[x_0-\delta,x_0+\delta]$ with $P=e^{x^2/2}(H'+bH)$ there, the corresponding bound for $|H'+bH|(x_0)$ is
$$\frac{n}{\delta}e^{|x_0|\delta+\delta^2/2}\left(2n+\int_J|b|\right)\sup_J |H|.$$

## Why it works

CHECKED. On $L^2(0,\delta)$ take kernel $P(x_0+u-v)$. Expand each polynomial in $u$. The range lies in a span of at most $n$ polynomial exponentials. Summing the rank-one traces gives $\delta P(x_0)$. Extension by zero and Young's inequality bound the norm by the local integral. For the derivative form divide out the Gaussian and split at zeros. A nonzero real exponential polynomial has at most $n-1$ real zeros by removing one exponential and differentiating repeatedly with Rolle's theorem. Integrating $H'$ on each sign interval costs at most twice the supremum.

## Limits

The first estimate also works for complex frequencies, while the zero count in the second needs real ones. The rank factor can be prohibitive. I did not verify all determinant estimates used for the paper's infinite support case.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open for projected, finite exponential sums only. On a physical-time window test an excited correlation after a controlled spectral truncation. Require the number of retained rates and the weighted derivative tail to be bounded uniformly in the cutoff. Failure of either condition rules out this use. A full transfer trace has no such rank bound supplied here.
