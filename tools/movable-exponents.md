---
name: Where power-law exponents stop excluding differential equations
does: Separate a first-order irrational-exponent obstruction from higher-order nonlinear counterexamples.
use_when: Critical asymptotics are proposed as evidence against a nonlinear algebraic differential equation.
kind: counterexample
field: Differential algebra and statistical mechanics
status: proved
checked: Codex checked the dominant balance and both higher-order witnesses by substitution.
source: https://hexagonmath.org/2612.06834v1 §6 linear versus nonlinear boundary theorem parts a and c
found: 2026-12-26
---

## Statement

PROVED. Suppose a branch has $y\sim C(v_c-v)^{-\gamma}$ and $y'\sim C\gamma(v_c-v)^{-\gamma-1}$ along a ray, $C\ne0$, $\gamma$ real nonzero. If $\sum c_{ij}(v)y^i(y')^j=0$ is a nonzero finite polynomial relation with every included coefficient analytic and nonzero at $v_c$, then $\gamma$ is rational. In contrast $\gamma=\sqrt2$ works at arbitrary $v_c$ in
$$2y^2(y'')^2-4y(y')^2y''+(y')^4=0,$$
and all exact powers with arbitrary complex exponent solve
$$2y(y'')^2-(y')^2y''-yy'y'''=0.$$

## Why it works

CHECKED. At least two monomials maximize $(i+j)\gamma+j$. Distinct tied monomials have different total degrees, giving rational $\gamma$. For a nonconstant pure power substitute $yy''/(y')^2=1+1/\gamma$ into the quadratic, leaving $2/\gamma^2-1$. The third-order identity is the numerator of $(y/y')''=0$. Constant powers satisfy it directly.

## Limits

If coefficients vanish, even $(1-v)^2(y')^2=2y^2$ admits exponent $\sqrt2$ at 1. The asymptotic of the derivative must be known too. The witnesses do not settle any particular series.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct application. A critical exponent gives no uniform positive mass.
- Three-dimensional Ising susceptibility (2026-12-26) — ARGUED, failed as a general nonlinear obstruction. Even proving an irrational exponent leaves the displayed higher-order escape.
