---
name: Preserving differential transcendence on sparse specializations
does: Convert independence of mixed derivatives to ordinary differential transcendence on irrational power curves or transcendental slopes.
use_when: Several variables can be marked separately before reducing to one generating function.
kind: algebraic
field: Analytic combinatorics
status: proved
checked: Codex checked injectivity of the Euler substitutions and the coefficient-minor argument.
source: https://hexagonmath.org/2612.06834v1 §2 univariate curve corollary following mixed-section poles
found: 2026-12-26
---

## Statement

PROVED. Let $F(x,y)$ have an absolutely convergent power series on a bidisk about zero and all mixed partials, including $F$, algebraically independent over $\mathbb C(x,y)$. For positive irrational $a$, $F(t,t^a)$ satisfies no algebraic differential equation over $\mathbb C(t)$ as a germ along small positive $t$. If the coefficients of $F$ are rational, the same holds for $F(t,ct)$ for each complex $c$ transcendental over $\mathbb Q$.

## Why it works

CHECKED. On the power curve, $t\partial_t$ acts as $x\partial_x+a y\partial_y$. After clearing denominators, a jet relation lifts because all $m+an$ are distinct and locally finite, so the first nonzero term cannot cancel. The lifted polynomial is nonzero since suppressing all jets involving $y$ derivatives leaves independent pure Euler jets.
For the ray, keep the slope $z$ formal. Distinct monomials in $t$ and the jets of $F(t,zt)$ are linearly independent over $\mathbb C(z)$ by substituting $z=y/x$ and retaining pure $x$ jets. Each finite list therefore has a nonzero coefficient minor in $\mathbb Q[z]$. It remains nonzero at $c$, defeating relations even with complex coefficients.

## Limits

The two arguments use different arithmetic assumptions. Neither covers $a=1$ or rational slopes in general. For differential-algebraic coefficient extensions use transitivity. The paper's multivariate moving-pole argument is a separate route.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The isotropic Wilson action is precisely a coincident parameter choice.
- Isotropic self-avoiding walks (2026-12-26) — ARGUED, failed as a direct diagonal specialization. The exponents collide on every homogeneous shell.
