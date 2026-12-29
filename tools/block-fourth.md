---
name: A logarithm-free fourth moment of block potentials
does: Convert one relative infrared estimate into a summable four-leg intersection bound.
use_when: An absolute infrared bound or a squared propagator sum loses a logarithm at dimension four.
kind: bound
field: Critical lattice spin systems
status: proved
checked: CHECKED by Codex (checking both Fourier integrals, the normalization and the marginal exponent).
source: https://hexagonmath.org/2612.07484v1 §2, sliding-scale and block sums lemmas, §4.1–4.2
found: 2026-12-27
---

## Statement

PROVED (Fourier step with its inputs exposed). For integer $d\ge3,L\ge1$, $\Lambda=[-L,L]^d\cap\mathbb Z^d$, take $G\ge0$ on $\mathbb Z^d$ with nonnegative integrable Fourier density on the torus with normalized Haar measure. Set $X_z=\sum_{x\in\Lambda}G(x-z)$, $Y=\sum_{z\in\Lambda}X_z$, $A=L^{-d}Y$. Suppose with $R=c/L$, fixed $0<c\le1$, for almost every $p$,
$$\widehat G(p)\le C A\max(1,(R/|p|_\infty)^2).$$
Then $\sup X_z\lesssim A$ and $\sum_z X_z^4\lesssim L^d A^4$, uniformly in $L$. In dimension four this last bound divided by $Y^2$ is $O((Y/L^6)^2)$ for $Y>0$.

## Why it works

PROVED. The source compares a small momentum to a box $[R/4,R]^d$ by moving two coordinates on a diagonal while fixing their difference. Only the first move needs the large factor $(R/|p|_\infty)^2$. Axis monotonicity finishes and the block Fourier mass controls the average on the box.

CHECKED. Majorize the block by a constant times $h(x)=\prod_i(1-|x_i|/(4L+4))_+$. Its Fourier transform is nonnegative with integral one and maximum $O(L^d)$. Inversion gives the supremum bound. Hausdorff–Young bounds the fourth sum by $C(\int(\widehat h\widehat G)^{4/3})^3$. The low part costs $O((L^d A)^{4/3}L^{-d})$ since $8/3<d$. Outside, $\int\widehat h^{4/3}\lesssim L^{d/3}$ gives the same cost. Squaring the propagator first would encounter exponent four.

## Limits

The source turns intersections into a Wick error via positive walk weights, cutting one path just before its first common site to preserve disjointness. That representation and the correlation inequalities were not re-proved. The estimate alone gives no smallness when $Y/L^6$ stays positive.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, worth testing on a connected scalar block only. Check the sign of the position kernel and the ratio $\widehat G(p)/A$ on a momentum shell under the actual mesh sequence, including contact terms. A loss growing with cutoff rejects the proposed input. Even success leaves the trace and other sectors open.
