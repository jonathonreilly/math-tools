---
name: Teacher-preserving rotations after whitening
does: Construct statistically indistinguishable linear prediction experiments with different intervention responses.
use_when: Prediction uses the data covariance but the intervention uses a different metric.
kind: counterexample
field: Statistical learning
status: proved
checked: Codex verified equality of laws and constructed a three-dimensional separating example.
source: https://arxiv.org/pdf/2612.36122v1 p. 8 and pp. 65–66, Proposition 36 and Example 37
found: 2026-12-28
---

## Statement

PROVED · Let $x\sim N(0,\Sigma)$ with $\Sigma>0$, $y=\beta^Tx+\eta$ with independent centered Gaussian noise, and $F$ a fixed real matrix with one column per input coordinate. For an orthogonal $Q$ fixing $\Sigma^{1/2}\beta$, set $F_Q=F\Sigma^{1/2}Q\Sigma^{-1/2}$. Then $(F_Qx,y)$ and $(Fx,y)$ agree in law. This holds for any number of independent samples and for any common measurable training or validation rule using only these pairs. The gradient norm $\|F_Q^Tw\|$ and directional response $\beta^TF_Q^Tw$ need not both be invariant.

## Why it works

CHECKED · Couple the inputs by rotating a standard Gaussian before coloring it by $\Sigma^{1/2}$. The teacher stays fixed. For a scalar feature take $\Sigma=\operatorname{diag}(1,1,\delta)$, $0<\delta<1$, $\beta=e_1$, $F=(1,1,0)$ and swap coordinates two and three. Then $F_Q=(1,0,\delta^{-1/2})$. For $w=1$ the teacher slope per unit predicted change along the gradient goes from $1/2$ to $\delta/(1+\delta)$, with exactly the same prediction experiment.

## Limits

Equality is distributional. Reusing the same unrotated sample can change a fitted model. If $Q$ commutes with $\Sigma$ both gradient statistics agree. For non-Gaussian designs covariance equality alone need not give equality of laws. I did not validate the asymptotic risk formulas or data analyses.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Only a warning for fitted coarse observables. Hold their covariance and response fixed while changing a discarded direction. Unless both constructions obey the Wilson law this is no counterexample to a Wilson estimate.
