---
name: An integrating factor for three coupled share dynamics
does: Dissipate two lag errors when the feedback uses a floor plus a multiple of the controlled share.
use_when: An affine access constraint leaves a term of uncontrolled sign in the derivative of a kinetic energy.
kind: decay-and-gaps
field: Dynamical systems
status: proved
checked: CHECKED the logarithmic cancellation and both dissipation coefficients by hand for zero diffusion.
source: https://arxiv.org/pdf/2612.40335v1 §§3.1 and 5.1, (3.3)–(3.4) and (5.2)–(5.4), pp. 5–7
found: 2026-12-26
---

## Statement

**PROVED**, zero-diffusion version. For $n\ge2$, positive probability vectors $p,q,w$, constants $k,\tau>0$, $0\le d<1$, $r=1-d$, $z>0$, put $h_i=d/n+rw_i$, $g_i=\sqrt{p_i}h_i$, $B=\sum g_i$, $\alpha=kz$. Suppose
\[
p'=q-p=v,\quad w'=\alpha(q-w)=\alpha u,\quad
\tau zq'=g-Bq,\quad \tau z'=B-z-\tau kz^2 .
\]
Let $I=\sum v_i^2/p_i$, $J=\sum u_i^2/h_i$, $K=\tau z I/4+\tau z\alpha r J/2$, $P=\prod h_i^{d/(nr)}$. Then
\[
(P(K-B))'\le -P[(B+\tau z+z)I/4+r\alpha(z+\tau z\alpha)J].
\]

## Why it works

**CHECKED.** The terms linear in $g$ reproduce $B'$. The leftover $-r\alpha B\sum w_i u_i/h_i$ equals $BP'/P$ since $\sum u_i=0$. Thus the product rule cancels it. For $d>0$, $P'/P=(d\alpha/n)\sum u_i/h_i\le\alpha$ by $h_i\ge d/n$ and $\sum q_i=1$. For $d=0$ the derivative is zero. Bounding the differentiated denominators by $v_i\ge-p_i$ and $ru_i\ge-h_i$ gives the pre-correction losses $(B+\tau z+z+\tau z\alpha)I/4$ and $r\alpha(z+3\tau z\alpha/2)J$. They absorb $\alpha K$.

## Limits

The floor and the exponent must match. At $d=1$ the formula is singular. For nonzero diffusion a separate integrable perturbation estimate is needed. I did not check every selection or calendar blow-up result. Dissipation of lags need not imply uniqueness of the limiting share vector.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No matching dynamics. A direct attempt to multiply a Wilson flow estimate by a product of local weights first needs a volume-independent lower bound on the factor. A fixed loss on each cell fails that test.
