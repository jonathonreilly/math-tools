---
name: Flat time reversal under inversion
does: Turn forward escape into instability of a globally attracting equilibrium with every Taylor coefficient zero.
use_when: A complete flow escapes backwards and one wants to separate attraction from stability.
kind: counterexample
field: Planar dynamics
status: proved
checked: Codex differentiated inversion and checked the two time directions and flatness estimate.
source: https://hexagonmath.org/2612.08232v1 §4, Gevrey lemma and inversion theorem
found: 2026-12-26
---

## Statement

PROVED mechanism. Let $X$ be globally Lipschitz on $\mathbb R^2$, $X(0)=0$, and every nonzero orbit tend to infinity backwards. Write $I(w)=w/|w|^2$. Put $Y(0)=0$ and $Y(w)=(2ww^\top-|w|^2 I_2)X(I(w))$ off zero. Assume $Y$ locally Lipschitz at zero. Then all forward $Y$ orbits converge to zero. The origin is stable iff all forward images under $X$ of each bounded ball are uniformly bounded in time. A forward escaping $X$ orbit supplies a nonconstant homoclinic orbit of $Y$.

For flat regularization take $X(z)=e^{1-\exp(|z|^2)}P(z)$ with $P(0)=0$ a real vector of finite arithmetic, sine and reciprocal formulas with all reciprocal values polynomially bounded globally and no real poles. Then $Y$ is flat at zero and locally Gevrey of every order $>1$.

## Why it works

CHECKED. The flow is $I\Phi^X_{-t} I$. Stability says exactly that points sufficiently far away cannot enter a given closed ball backwards. For regularity set $U=1+|w|^{-2}$. On a complex polydisk of radius $cU^{-L}$ each subexpression changes by at most $1/4$ after polynomial shrinkages, so the real part of the inner exponential is at least $c'e^{|w|^{-2}}$. Cauchy bounds order $n$ by $C^{n+1}n!U^{Ln+d}e^{-c'e^{|w|^{-2}}}$. Dominate the exponential by $C_p e^{-c_p U^p}$ and optimize to get order $1+L/p$ for arbitrarily large $p$.

## Limits

ARGUED. The time change preserves orbit sets when both fields are complete. It does not preserve quantitative rates. I did not check the program encoding or analytic return-map classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct application. The construction illustrates why qualitative attraction under renormalization alone gives no uniform decay rate.
