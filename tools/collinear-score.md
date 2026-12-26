---
name: Collinear tests for a coupled Gaussian drift
does: Decide whether adding a velocity-derived drift and diffusion preserves an interpolation law on a time interval.
use_when: A coupling has correct endpoints but stochastic and deterministic evolution disagree.
kind: comparison
field: Stochastic processes and flow matching
status: proved
checked: CHECKED by Codex by deriving the heat equation and a quadratic obstruction.
source: https://arxiv.org/pdf/2612.40989v1 — §3, Proposition 1, Theorem 2 and Appendix A.1
found: 2026-12-26
---

## Statement

PROVED. Let $Z\sim N(0,I_d)$ and $X$ have finite second moment under any joint law. On an open subinterval of $(0,1)$ put $k=1-t$, $Y_t=kZ+tX$, $v_t=E[X-Z\mid Y_t]$, $m_t=-E[Z\mid Y_t]/k$ as functions of position. Assume densities $q_t>0$ with integrable weak gradients, continuous $g_t>0$, and a well-posed forward equation for
$$dU_t=(v_t+g_t^2 m_t/2)(U_t)\,dt+g_t\,dW_t.$$
Starting with $q_t$ at any interior time preserves the prescribed marginals forward exactly when $u\cdot Z$ and $u\cdot X$ are independent for every unit $u$. Equality $m_t=\nabla\log q_t$ additionally requires and suffices with $E[(I-uu^T)Z\mid u\cdot Z,u\cdot X]=0$ for every such $u$.

## Why it works

CHECKED. Subtract the continuity equation. Only $\operatorname{div}(q_t m_t-\nabla q_t)=0$ is needed. Rescale to $X+bZ$ with $b=k/t$ and density $p_b$. Since $\partial_b p_b=-\operatorname{div}(p_b E[Z\mid X+bZ])$, the test is $\partial_b p_b=b\Delta p_b$. Thus $E\exp(i\xi\cdot(X+bZ)+b^2|\xi|^2/2)$ is constant. Gaussian tails make this entire in $b$, giving factorization at all collinear frequencies and the converse. The transverse Fourier components of the current give the extra conditional expectation.

For any orthogonal projection $P$, the residual in the squared-norm test divided by $g_t^2$ is $\operatorname{rank}P+E\langle PY_t,Pm_t\rangle=-tE\langle PX,PZ\rangle/k$. A strict reduction in $E|X-Z|^2$ versus independence fails this test with $P=I$.

## Limits

An isolated time does not justify continuation. With $X$ a quarter-turn of planar $Z$, the projections pass while a nonzero circulating current remains. The empirical correction and terminal errors were not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. This can reject a Gaussian interpolation used for stochastic transport. Group-valued links lack the affine Gaussian endpoint identity. Even preservation of all one-time laws would leave decay open.
