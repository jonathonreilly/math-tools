---
name: Stopped Brownian test for endpoint traces
does: Turn a noise-only maximal estimate into a deterministic interpolation embedding using one Brownian coordinate.
use_when: A stochastic trace estimate at exponent two looks stronger than deterministic trace theory allows.
kind: bound
field: Stochastic evolution equations
status: proved
checked: Reader checked the interpolation weights, product drift and absorption by hand
source: https://arxiv.org/pdf/2612.40762 Theorem 1.2(3), §4.3 Proposition 4.3, pp. 26–27
found: 2026-12-26
---

## Statement

PROVED. Let $X$ have martingale type two, $C$ densely defined, invertible and sectorial of angle below $\pi/2$, with exponentially stable analytic semigroup and deterministic maximal $L^2$ regularity on finite intervals (zero-initial forcing in $L^2(X)$ controls both $v'$ and $Cv$ there). Write $E=[X,D(C)]_{1/2}$ for complex interpolation, $R=(X,D(C))_{1/2,2}$ for real interpolation. Fix $T>0$ and a standard real Brownian motion $W$ on a filtered probability space. For every $x\in D(C^3)$ there is a progressive $E$-valued $g$ such that
$$v_t=\int_0^t e^{-(t-s)C}g_s\,dW_s,\quad
\|g\|_{L^2(\Omega\times[0,T];E)}\lesssim\|x\|_R,\quad
\|x\|_E\lesssim_T\|x\|_X+\mathbb E\sup_{t\le T}\|v_t\|_E.$$
Thus a uniform $L^2(\Omega;C([0,T];E))$ estimate by that input norm implies $R\hookrightarrow E$ by density, even for noise with only one active direction.

## Why it works

Set $B=(2C)^{1/2}, P_r=e^{-rB}$, $b=1+W$ stopped at zero or $T$ at time $\sigma$, and $g_s=1_{s\le\sigma}b_sB^2P_{b_s}x$ (zero at zero). CITED killed Brownian occupation density $2\min(1,r)$ bounds the cost. CHECKED. The operator $rB^2P_r$ maps $X,D(C)$ to $E$ with bounds $O(r^{-2}),O(1)$, giving squared cost bounded by a constant times $\int r^{-3}K(r^2,x)^2dr=\frac12\|x\|_R^2$ with the usual $K$-norm.

CHECKED. In $P_bv+\frac12H(b)x$, $H(r)=(I+rB)P_{2r}$, the $v$ drift cancels since $P''=2CP$. Cross variation gives $-rB^3P_{2r}x$, cancelled by $H''x/4$. Taking expectations after localization gives $2\mathbb E[P_{b_\sigma}v_\sigma]=H(1)x-\mathbb E H(b_\sigma)x$. The atom $p=\Pr(b_\sigma=0)>0$ recovers $px$. Choose $\delta$ so the contribution of $0<b_\sigma<\delta$ costs at most $p\|x\|_E/2$, then use smoothing from $X$ away from zero.

## Limits

The absorption divides by a small hitting probability as $T$ shrinks. I did not replay the stochastic continuity and approximation arguments or the separate $p>2$ theorem.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. It detects an impossible trace estimate for auxiliary noise. A diagonal free generator already has this test, which supplies no lower spectral edge.
