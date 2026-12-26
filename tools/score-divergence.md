---
name: Coercivity by subtracting a score divergence
does: Turn a sign-indefinite derivative average into a strict fourth-moment bound.
use_when: Forward and backward shape inequalities survive at smooth approximants but their scores may not converge.
kind: bound
field: Parisi variational problem and parabolic PDE
status: proved
checked: CHECKED here in Lean 4.37.1 for the full polynomial identity and rational margin, by hand for the derivative rules
source: [Family 281, §§3–5, shape signs, rational certificate and curvature](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Full-support-of-the-zero-temperature-Sherrington-Kirkpatrick-order-parameter-September-27-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $f>0$ be a smooth probability density on the line, $r,s$ smooth real functions with $f'/f=r-s$. Put $v=r'$, $w=r''$, $z=r'''$ and
\[
 R=r^2,\quad K=rs,\quad b=-w/r,\quad j=s'-(s/r)v,\quad
 B=b-2v,\quad S=z+bv-2Rb,\quad L=-rs'' .
\]
Assume $r$ has only isolated zeros, ratios extend smoothly there, $R,K,v,j,B,S,L\ge0$, all terms below are integrable against $f$ and $rfF$ vanishes at both ends. Then
\[
 E_f[z^2-12vw^2+6v^4]\ge
 \frac{1661507}{1521000000}E_f v^4 > \frac1{1000}E_f v^4
\]
when $E_fv^4>0$ (use weak inequalities otherwise).

## Why it works

CHECKED. For $D=r\partial_x$ the derivatives of $(R,K,v,b,j)$ are $(2Rv,2vK+Rj,-Rb,-z-bv,-jv+Kb-L)$. Thus $W(F)=DF+(v+R-K)F=(rfF)'/f$ has mean zero. Choose
\[
 Q=vb/13+53v^2/24+19Kv/16-19Rb/8+73Rv/48,\qquad
 T=2331Rv/10000+87jv/2500 .
\]
Treat $b$ as independent. Take $F$ to be the integral of $2Q+T$ from $0$ to $b$ in that variable, plus
$4663v^2j/5000+6853v^3/10000-1051Kv^2/400-1073Rv^2/500$.
The coefficient of $z$ in $W(F)$ is $-\partial_b F$, so subtracting $W(F)+(z+Q)^2+ST$ removes every $z$. Also subtract $L(4663v^2/5000+87bv/2500)$. With $b=B+2v$ the remainder is a positive-coefficient polynomial in $R,K,v,B,j$ plus the following five squares times positive coefficients, in order:
\[
 Rj(b-7v)^2,\quad RB(b-7v/3)^2,\quad Kv(b-9v/2)^2,\quad
 vB(K+R/4-v/7)^2,\quad (vb-14v^2/5-13Kv/4+4Rv/3)^2 .
\]
The multipliers are $(337,732,411,22922,647)/10000$. The [kernel-checked expansion](../work/openai/b10/Curvature.lean) gives all 22 coefficients, including the retained $v^4$ term. Integrate, then pass only the inequality involving $v,w,z$ to limits.

## Limits

The kernel checks the displayed polynomial decomposition after substituting the derivative rules, and the cleared numerical comparison. The integration, boundary decay, positivity and PDE approximations are separate. I did not audit the entire shape propagation proof. A negative $B$ or $j$ invalidates this certificate.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, open as a method. On the symmetric doubled seam try subtracting a Haar divergence including the Wilson score from the signed energy defect. Test the first noncommuting two-plaquette block for a residual controlled by invariant squares and check its abelian restriction. An uncontrolled boundary term or a coefficient growing with the number of links ends this attempt. The one-dimensional signs above have no established Wilson analogue. See the [midpoint trial](midpoint-flux.md) for a partial test of this strategy using a different divergence.
- Full replica symmetry breaking in mixed spin glasses (2026-12-22) — ARGUED. First expand the extra derivatives of the covariance function in the curvature equation. They must fit the positive terms after integration.
