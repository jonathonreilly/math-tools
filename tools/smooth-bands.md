---
name: Smooth summation of simultaneous exponential expansions
does: Recover values from all-order real asymptotics with a common holomorphic product domain.
use_when: Independent collision scales and logarithmic terms prevent using a sharp cutoff or iterated real estimates.
kind: multiscale
field: Operator products and complex analysis
status: proved
checked: CHECKED by Codex — checked the transform, derivative sign, support, contour power balance and a flat counterexample.
source: https://hexagonmath.org/2612.05728v1 — §§1–4, Summation on a tree, explicit cutoff and uniformity at unrelated speeds
found: 2026-12-22
---

## Statement

PROVED as an implication. For fixed finite $h$, let $F$ be bounded on the late real orthant and have in each slot uniform expansions $\sum_{\rho<H,j}a_{\rho j}t^j e^{-\rho t}+O_H(e^{-Ht})$ to arbitrarily high cutoffs off the rates with other times real and late. Use fixed locally finite nonnegative real rates and bounded finite degrees on each bounded rate interval. Assume holomorphy on the product $x_i>T_*+2\log(2+|y_i|)$, $z_i=x_i+iy_i$, and modulus at most $C\exp(C\sum_i[x_i+\log^2(2+|y_i|)])$. The paper allows compact passive shape data with uniform bounds and finite angular Fourier support at each rate.

Independently draw $D=-2+\sum_{j\ge1}U_j$, $U_j$ uniform on $[0,6/(\pi^2 j^2)]$, and $V=1+$ the sum of eight independent uniforms on $[0,1/8]$. Let $S_N$ sum $N$ independent copies of $V$, independent of $D$. Use $\varphi_N(\rho)=P(D\le\rho\le D+S_N)$ and replace each monomial by $(-\partial_\rho)^j[e^{-\rho t}\varphi_N(\rho)]$. For $N_i\ge4$ the finite operations commute. At sufficiently late times in fixed bounded imaginary strips the product error is at most
$$C_h\left(\prod_i[1+e^{2\Re t_i}(C_1 e^{-\Re t_i})^{N_i}]-1\right).$$
Dyadic differences therefore converge normally, independently in each slot.

## Why it works

CHECKED. The plateau includes $[0,N-2]$ and support lies in $[-2,2N-1]$. The transform is $G(s)(B(s)^N-1)/s$ with $G,B$ the moment generating functions of $D,V$. One power of $t$ gives $e^{-\rho t}(t\varphi_N-\varphi_N')$. On $z=A+iv+3\log(1+iv)$ the eight uniform factors beat sixth-power growth from $e^{2\Re z}$. The first order $\sqrt{|s|}$ factors of $G$ supply stretched exponential damping. Moving the contour kills the high-order remainder. Mixed forward differences kill constant modes, a geometric mean distributes the first positive decay among varying coordinates, and telescoping restores evaluations without growing spectator losses.

## Limits

I did not check the full several-variable continuation or whether a given lattice model supplies the domain. Even $e^{-t^2}$ has zero real expansion to every order and violates the vertical growth bound. Sharp partial sums need separate control.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open for short distances. Test two separated clusters of renormalized Wilson observables under independent complex dilations. Failure of a mesh-independent product domain or vertical growth bound kills the route. This addresses OPE reconstruction only and does not identify perturbative coefficients.
