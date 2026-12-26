---
name: Off-diagonal sign reversal by projecting a null variation
does: Turn scalar positivity of an interior response into a positive remote variation of a null area derivative.
use_when: A signed boundary observable comes from an extremal surface with a parallel projected normal.
kind: counterexample
field: Geometric analysis and gravity
status: conditional
checked: CHECKED the projected norm, scalar sign and support separation by hand.
source: https://arxiv.org/pdf/2612.39793v1 §II (4)–(16), pp. 2–4
found: 2026-12-26
---

## Statement

PROVED in the following model. Use $d>2$, $\ell,R>0$, the metric $\ell^2 z^{-2}(dz^2-dt^2+dr^2+r^2d\Omega_{d-2}^2)$ on $z\ge\ell$, and the cap $t=0,\ r^2+z^2=R^2+\ell^2$. Assume a smooth extremal continuation for boundary $t=\lambda f,\ r=R+\lambda f$ on $z=\ell$, with $f$ smooth, nonnegative, nonzero and zero near $p$. For outward unit conormal $n_\lambda$, $k=\partial_t+\partial_r$ and $c>0$, one has $\partial_\lambda(c\,k\cdot n_\lambda)(p)|_0>0$. CITED physical input is the extremal-area prescription identifying this expression with the expansion for the appropriate $c$.

## Why it works

Project $k$ off $n$. On the cap the projected field at the rim extends parallel in the normal connection (the time unit normal and the Euclidean radial unit normal scaled by $z/\ell$ form a parallel frame, with constant coefficients on the rim). The Jacobi equation reduces to $(-\Delta+(d-1)/\ell^2)u=0$ with trace $f$. At the fixed point only the normal derivative remains. CHECKED. The rim conormal has radial component $\ell/\sqrt{R^2+\ell^2}$, so $k\cdot k_\perp=-(k\cdot n)^2<0$. The outward derivative of $u$ is strictly negative by the strong minimum principle and Hopf lemma. Their product times $c$ is positive. Disjoint support removes every local contact term.

## Limits

The sign needs the Lorentzian projection, fixed observation point and scalar reduction. Constant displacement has the opposite sign. The effective entropy expansion in §III was not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use. A Euclidean positive metric cannot give the negative projected square in this argument.
