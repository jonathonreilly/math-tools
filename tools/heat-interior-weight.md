---
name: Gaussian interior weight with growing data
does: Bound heat convolutions inside a window and leakage from outside in one weighted supremum norm.
use_when: Coefficients grow in space and the boundary must become invisible over a fixed time horizon.
kind: multiscale
field: Stochastic PDE
status: proved
checked: Reader derived explicit constants for both deterministic convolution bounds
source: https://arxiv.org/pdf/2612.40803 §4 Proposition 4.1, pp. 10–12, and application pp. 16–17
found: 2026-12-26
---

## Statement

PROVED (explicit constants from the proof). Let $p_v$ be the centered normal density of variance $v$ on the line. Take $T,L,A\ge1$, $B,C,\beta,\lambda>0$, $\alpha>-1$, $0\le\gamma\le1$. Set
$$\psi(t,x)=\exp((A|x|+C)e^{Bt}),\quad
\phi(x)=\exp(\lambda(L/2-|x|)^2),\quad I=[-L/2,L/2].$$
Assume $BC>4\beta(A^2 e^{2BT}+\lambda^2L^2)$ and $\lambda<1/(4\beta T)$. For $|x|\le L/4$, $0\le t\le T$, put $h=t-s$, $z=y-x$. Integrate
$$h^\alpha p_{\beta h}(z)|z|^\gamma\,\frac{\psi(s,y)}{\psi(t,x)}\,w(x,y)\,dy\,ds$$
over $0<s<t$ and the specified $y$ region. With $D=B(A|x|+C)$ the bounds are

- $I$, $w=\phi(x)/\phi(y)$, at most $2\Gamma(1+\alpha)[D-4\beta(A^2e^{2BT}+\lambda^2 L^2)]^{-1-\alpha}$.
- $I^c$, $w=\phi(x)$, at most $2\sqrt2\Gamma(1+\alpha)[D-4\beta A^2e^{BT}]^{-1-\alpha}$.

## Why it works

CHECKED. The log time ratio is at most $-De^{Bs}h+Ae^{Bs}|z|$. Absorb $|z|^\gamma$ into another $e^{Ae^{Bs}|z|}$. Inside, add at most $\lambda L|z|$. Apply $\mathbb E e^{c|Z|}\le2 e^{c^2\beta h/2}$ and integrate the decaying time power to infinity. Outside, $\phi(x)\le e^{\lambda z^2}$, so replace $p_{\beta h}$ by $\sqrt2 p_{2\beta h}$ and retain $e^{Bs}$ in the negative term. In both cases the argument works even for $x\in I$.

## Limits

The interior gain after removing the weight is $e^{-\lambda L^2/16}$ or better, but the required $C$ costs order $\lambda^2 L^2$ in the exponent. Choose $\lambda$ small before sending $L$ to infinity. For squared kernels redo the parameter restrictions. I did not verify the full SPDE comparison, stopping or uniqueness proofs.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Try only for localization along an auxiliary heat flow. Test whether converting back to the unsmoothed transfer trace reintroduces a power of the mesh count. No such conversion supplied. The same heat estimate holds for the free field. No direct gap application.
