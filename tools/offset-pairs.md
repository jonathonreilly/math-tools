---
name: Symmetric probes sized by a deterministic error bound
does: Track an unknown center from binary responses with a schedule that adjusts to a positive background failure rate.
use_when: A symmetric loss has zero slope at the optimum and querying there cannot resolve the sign of the error.
kind: comparison
field: Stochastic approximation
status: proved
checked: CHECKED by Codex by subtracting the cosine series and optimizing the conditional second-moment bound.
source: https://arxiv.org/pdf/2612.36079v1 Theorem 2, pp. 9–11 and Appendix E, pp. 21–23
found: 2026-12-26
---

## Statement

PROVED (paired update under explicit moment conditions). A real parameter $\theta$ lies in a known interval of radius $w_0>0$. Let the current estimate $\mu$ lie there and satisfy $E(\theta-\mu)^2\le m\le w_0^2$, $m>0$. Query $\mu\pm w$, $w=\sqrt m$, receiving conditionally independent Bernoulli flags $b_\pm$ with means $p_0+g(e\mp w)$, $e=\theta-\mu$. Both probes must be allowed. For $|e|\le2w_0$, $0<w\le w_0$, assume valid probabilities, $0\le g(z)\le az^2$ at all relevant offsets, and
$$e[g(e+w)-g(e-w)]\ge4aswe^2,\qquad a>0,\quad0<s\le1.$$
Write $\sigma^2=p_0(1-p_0)$, $\beta=(1-2p_0)_+$, $D=\sigma^2+2a\beta m>0$. Suppose $\zeta=8a^2s^2m^2/D\le1/2$. Project $\mu+(2as m^{3/2}/D)(b_- - b_+)$ back into the interval. Its mean-square error is at most $m'=m(1-\zeta)$ at expected excess loss at most $4am$ for the pair.

## Why it works

CHECKED. The squared difference of flags has conditional mean $2\sigma^2+(1-2p_0)(g_++g_-)-2g_+g_-$ with $g_\pm=g(e\mp w)$. For gain $h$ the coefficient of $e^2$ in the resulting error upper bound is $1-8as\sqrt m\,h+2a\beta h^2$, nonnegative for the stated gain. Replace $E e^2$ by $m$ and minimize $m-8as m^{3/2}h+2Dh^2$. For $g(z)=\sum_j c_j(1-\cos(\lambda_j z))$ with nonnegative coefficients, $a=\sum c_j\lambda_j^2/2>0$, $|\lambda_j|\le L$, $2Lw_0<\pi$, the sine difference formula gives $s=\mathrm{sinc}(Lw_0)\mathrm{sinc}(2Lw_0)$ with $\mathrm{sinc}(x)=\sin(x)/x$ extended at zero.

## Limits

ARGUED. Start at the center with $m=w_0^2$ and check the gain condition there. It persists as $m$ decreases. Zero background gives a quadratic decrement in $m$, positive variance eventually gives a cubic one. Wider intervals can alias the center. I checked the update, not the full summed regret constant.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. Paired probes can estimate an odd response but neither independent sampling nor an estimate of a response proves a cutoff-uniform upper bound.
