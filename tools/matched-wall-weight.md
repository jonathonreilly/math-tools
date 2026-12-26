---
name: Matching a boundary profile to a weighted Hardy inequality
does: Absorb a bilinear boundary-layer error with the same positive weight used to build the trial profile.
use_when: Both traces vanish on the wall and the normal Jacobian has a controlled logarithmic derivative.
kind: bound
field: Fluid mechanics and weighted inequalities
status: proved
checked: Ground-state factorization, endpoint sign and curved change of variables (Codex, by hand)
source: https://hexagonmath.org/2612.07766v1 §3 Lemma 3.1 and Theorem 3.2, §5 Theorem 5.1
found: 2026-12-26
---

## Statement

PROVED. On $0<s<h\le\infty$ let $k>0$, $f$ locally absolutely continuous up to zero with $f(0)=0$, $J\ge0$ nonincreasing. With $g=k\operatorname{sech}^2(ks)$,
$$2k\int_0^h g f^2J\,ds\le\int_0^h(f')^2J\,ds.$$
Equality holds for $J=1,h=\infty,f=\tanh(ks)$. For a positive smooth Jacobian initially one, replace monotonicity by $J/J_R$ nonincreasing, $J_R=(1+s/R)^2$, $R>0$. Then take $\xi=s/(1+s/R)$ and $g=k\operatorname{sech}^2(k\xi)/J_R^2$.

## Why it works

Let $F=\tanh(k\xi)$, with $\xi=s$ and $J_R=1$ in the first case. CHECKED. $\xi'=1/J_R$, so $JF'=k(J/J_R)\operatorname{sech}^2(k\xi)$ and $-(JF')'\ge 2kgFJ$ even across downward jumps. Expand $f=Fw$, retain the nonnegative $JF^2(w')^2$ or discard it, and integrate the cross term. The upper boundary term $JF'f^2/F$ is favorable, the lower tends to zero by $F'/F\le1/s$ and weighted Cauchy–Schwarz. Work on finite subintervals before taking limits.

Normalize the trial profile by $\varphi'=-g/\int_0^h g$. For two vanishing functions the weighted product integral against $2|\varphi'|J$ is at most the product of their derivative norms divided by $k\int_0^h g$. In the curved case substitution gives $\int_0^h g\ge\tanh(k\xi(h))-2\log(2)/(kR)$. In the flat case the paper balances the trial energy of order $k$ against the strain term of order $k^{-2}$.

## Limits

A nonpositive lower estimate for the normalization is useless. The inequality still requires zero trace and control along the normals. I did not check the rim corrections, examples or numerical efficiency estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Untested. Try a smooth collar interpolation whose residual and normal transport field both vanish on the anchoring slice. Kill if holonomy leaves an unconstrained constant mode or the normal derivative energy scales with the number of lattice links. This inequality is group-blind.
- Wall-to-wall optimal transport (2026-12-26) — ARGUED, open. Compare the equality profile with the incompressibility constraint on a candidate extremizer.
