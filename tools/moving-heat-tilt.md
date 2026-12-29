---
name: Stability of a moving Cole–Hopf integral
does: Control a translated log heat average under a change of coordinates with square-integrable strain.
use_when: A drift samples a primitive far down a half-line and the primitive need not converge.
kind: bound
field: Parabolic asymptotics
status: proved
checked: CHECKED by Codex by balancing the square-root increment against the Gaussian exponent
source: https://arxiv.org/pdf/2612.40865 Lemma 6.4(a)–(b), pp. 51–52, (6.43)
found: 2026-12-26
---

## Statement

PROVED. Fix $\beta,\nu,C_0>0$, $\alpha\ne0$, $p=\beta T$. For $B$ locally absolutely continuous on $[0,\infty)$, $B'\in L^2(0,\infty)$ and bounded measurable on the negative side, put
$$H_B(T,z)=-\frac{\nu}{\alpha}\log\int_{\mathbb R}
\exp\left(-\frac{(y-p-z)^2}{4\nu T}-\frac{\alpha B(y)}{\nu}\right)\frac{dy}{\sqrt{4\pi\nu T}}.$$
Uniformly for $|z|\le C_0\sqrt T$, $H_B=B(p)+o(T^{1/3})$, $\partial_zH_B=o(T^{-1/3})$. If $\chi(x)=x+E(x)$ on $[0,\infty)$ is $C^1$, $\chi(0)=0$, $1/2\le\chi'\le3/2$, $E'\in L^2$, $E'(x)\to0$, and $D\circ\chi=B$ there with $D$ bounded measurable on the negative side, then
$$H_D(T,z)=H_B(T,z-E(p))+o(1).$$

## Why it works

CHECKED. Divide by the weight at $p$. A unit interval gives a lower bound of order $T^{-1/2}$. The region below $p/2$ is exponentially small. Above it increments are at most $\|B'\|_{L^2(p/2,\infty)}\sqrt{|y-p|}$. Outside any fixed multiple of $T^{2/3}$ the Gaussian wins by an exponential in $T^{1/3}$, also for the first moment. Inside, the logarithmic variation is $o(T^{1/3})$. Differentiating the logarithm averages $-(y-p-z)/(2\alpha T)$, so shrink the fixed multiple. For the substitution $y=\chi(x)$, $E(p)=o(\sqrt T)$ and $E(x)-E(p)=o(T^{1/3})$ throughout the window. Its cross term with $O(T^{2/3})$ divided by $T$ is $o(1)$, and the Jacobian tends uniformly to one.

## Limits

ARGUED. A central window of width just $\sqrt T$ need not exhaust the tilted mass. No rate for the tail norm is assumed. I did not check the later conversion to fixed-width convolution.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No identified moving scalar heat integral for the Wilson defect. A potential use is the asymptotic phase problem for viscous conservation laws with long tails.
