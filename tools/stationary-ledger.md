---
name: Coefficient test for stationary trial energies
does: Checks two rounded series against one another without evaluating the unknown interaction.
use_when: The coupling is linear at fixed trial parameters and the penalty is known.
kind: counterexample
field: Variational polaron theory
status: proved
checked: CHECKED by Codex — derived the residual identity and a lower bound excluding the printed quartic.
source: https://hexagonmath.org/2612.09643v1 §§1–3
found: 2026-12-28
---

## Statement

PROVED (§1, formal version). Let $u$ be a formal variable, $F,K$ real power series, $d(0)=0$, $B=uF(d)-K(d)$ and $uF'(d)=K'(d)$. For each $n\ge2$,
$$ (n-1)[u^n]B=[u^n]K(d). $$
For $K=3d^2/(4(1+d))$ and $d=xu+yu^2+zu^3+\cdots$ this requires
$$4[u^4]B=2xz+(y-3x^2/2)^2-5x^4/4.$$
The normalization of $F$ includes the paper's factor ten.

## Why it works

Differentiate the value and subtract the value from $uB'$. The interaction cancels and the parameter derivative multiplies the stationarity residual. CHECKED. Even dropping the square, $x\in[1.135,1.145]$, $z\in[1.875,1.885]$ give $4[u^4]B\ge 2(1.135)(1.875)-5(1.15)^4/4>2$, incompatible with a quartic at most $0.145$. This needs no bound on $y$.

## Limits

CHECKED. For residual $R=uF'-K'$ the correction is $uRd'$. A nonstationary trial, a varying external parameter or explicit nonlinear coupling changes the test. Consistency cannot identify the true coefficients. I did not check the separate analytic expansion of the integral or the digit search.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. For a stationary coarse-action ansatz, compare its pressure coefficients with its proposed saddle before trusting any subtraction. Reject at the first disjoint coefficient intervals. Untested. A passing check says nothing about the uniform error in the exact pressure.
