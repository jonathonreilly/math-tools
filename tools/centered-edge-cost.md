---
name: Sharp edge energy by centering a transformed interval
does: Lower-bound a nonlinear difference product at fixed transformed length, with equality on symmetric endpoints.
use_when: Cauchy–Schwarz loses the extremizer and a derivative is the square of a change-of-variable derivative.
kind: bound
field: Boolean noise inequalities
status: proved
checked: CHECKED by Codex by hand for the change of variables, midpoint argument and convexity test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hellinger-contraction-with-arbitrary-Boolean-output-bias-September-24-2026/main.pdf §4 and §5, calibrated edge comparison
found: 2026-12-22
---

## Statement

**PROVED.** Put $H(x)=\sqrt{1-x^2}$, $F(x)=\int_0^x H(t)^{-3/2}dt$, $A(x)=x/H(x)$ on $(-1,1)$. For $x,y$ there, write $v=(F(x)-F(y))^2/4$, $z=F^{-1}(\sqrt v)$. Then
$$\tfrac14(x-y)(A(x)-A(y))\ \ge\ z^2/H(z)=v+\Phi(v).$$
On $[0,F(1)^2)$, $\Phi$ and $j(v)=\Phi(v)/v$ (set $j(0)=0$) are nonnegative increasing convex functions. $\Phi'(v)/v$ increases on the open interval.

**CHECKED** portable version of the first inequality. Take any odd increasing $C^1$ change $F$ on a symmetric open interval with $F'>0$, $A'=(F')^2$, and $\ell=\log F'\circ F^{-1}$ even and convex. Replace the right side by $z(A(z)-A(-z))/2$.

## Why it works

Divide by $v>0$ and change variable to $G=F(x)$. The ratio is the product of averages of $e^\ell,e^{-\ell}$ on the transformed interval. It equals $E\cosh(\ell(U)-\ell(V))$ for two independent uniform points. Given their distance, the midpoint is uniform on a shorter interval with the same center. At fixed distance the integrand increases with absolute midpoint by convexity and evenness. Centering minimizes every such average. Equal endpoints are immediate.

For the stated $H$, $\ell''=\tfrac34(H+H^{-1})$ in the transformed variable, increasing on the positive half. After centering, average $\cosh(\ell(a\sqrt v)-\ell(b\sqrt v))-1$ over $a,b$ uniform on $[-1,1]$. Order their absolute values. The second derivative of the inner difference has sign given by the difference of $Q(t)=t(t\ell''-\ell')$ at the ordered arguments. Since $Q'=t\ell''-\ell'+t^2\ell'''\ge0$, convexity follows. Finally $\Phi'/v=j/v+j'$.

## Limits

The portable statement supplies centering only. The extra curvature uses more derivatives. The paper applies the convex correction to the largest Fourier coefficient at a first contact with the conjectured curve. Neither the remaining spectral stability estimates nor the manuscript's finite certificates were replayed.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Apply edgewise to bounded invariant readouts under the two-time joint law. Kill a proposed gap proof with small readouts. The correction is $o(v)$ near zero and cannot repair a missing quadratic gap. It can still sharpen finite-amplitude inequalities.
- ARGUED (2026-12-22) · Untested. For sharp discrete isoperimetric profile problems, test whether the conjectured extremal edges are centered in the transformed coordinate.
