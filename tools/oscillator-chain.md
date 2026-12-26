---
name: Mean cancellation across a chain of oscillators
does: Replace the sum of absolute first-order stiffness errors by one signed error and a quadratic cost.
use_when: Many short pieces of a positive oscillator share matching state variables but have different frequencies and stiffnesses.
kind: multiscale
field: Nonlinear waves
status: proved
checked: Codex by hand, the primitive correction and both regimes, with the polynomial cancellation also checked in Lean
source: https://hexagonmath.org/2612.08138v1 §5, Transport through a period of generations, first chain lemma
found: 2026-12-26
---

## Statement

PROVED. Let $A\ge1$. On a nonempty finite chain of arcs of durations $T_s\in[d_0,A]$, $d_0>0$, solve
$$
 x'=\rho_s v,\qquad v'=-\rho_s c x
$$
with continuous state at the joins, constants $\rho_s\ge0$ and piecewise continuous $A^{-1}\le c\le A$. For a single $b\in[A^{-1},A]$ set
$$
 E_b=bx^2+v^2,\quad \tau=\sum_s\rho_s T_s,\quad
 e=\sum_s\rho_s\left(bT_s-\int_s c\right).
$$
Either endpoint energy is bounded by the other times $\exp(40 A^5\tau^2+4A|e|)$. Choosing $b=\sum_s\rho_s\int_s c/\tau$ when $\tau>0$ kills $e$.

## Why it works

CHECKED. Continue $G'=\rho_s(b-c)$ across the joins starting with zero. Then $|G|\le A\tau$ and $G_{\rm end}=e$. For $D=E_b-2Gxv$ the first derivatives of the energy cancel, leaving $D'=-2\rho_sG(v^2-cx^2)$. If $4A^2\tau\le1$, then $S=x^2+v^2\le2AD$, so $|D'|\le4A^3\rho_s\tau D$. Integrate in either direction. At the last endpoint $|D-E_b|\le2|e|S$ costs a factor at most $1+4A|e|$ either way.

Otherwise $|S'|\le2A\rho_s S$. Comparing to $E_b$ at both ends costs $2\log A+2A\tau\le 40A^5\tau^2$ in the exponent. The zero solution needs no logarithms.

## Limits

A change of $b$ between chains costs up to $A|\Delta b|$ in the exponent. Seam multipliers have their own costs. The gain requires small total phase length and a matched average. I did not check all the active transfers or the limiting singular solution.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open as error control. In a reduction of the rectangular trace ratio to short transfers, first exhibit a common positive quadratic form and cancellation of the two signed first variations. Kill the proposal if changing frames across the joins costs first order or the sum of squares grows with the cutoff. This comparison alone has no group dependence or strict gain.
