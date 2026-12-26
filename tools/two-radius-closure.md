---
name: Positive block closure from two reference scales
does: Combine a diffusive response at one scale with an attenuated transport block at another while preserving strict positivity.
use_when: Different channels sample different geometry and a fitted cross term risks a negative Schur complement.
kind: construction
field: Transport theory
status: tested-only
checked: CHECKED by Codex by deriving the sufficient block inequality and the failure test for a free cross term.
source: https://arxiv.org/pdf/2612.41062v1 — pp. 3 and 8–9, (5), Fig. 2
found: 2026-12-26
---

## Statement

ARGUED model, tested numerically. CHECKED algebraic guarantee under explicit assumptions. Let $D$ be positive definite, $C$ symmetric, $v$ a column, $h,F>0$, $0\le f\le1$, $z\ge0$. Require
$$\begin{pmatrix}Fh&v^T\\v&C\end{pmatrix}\succeq0.$$
Put $B=(D+fC)/F$, $m=fv/F$, $s=m^TB^{-1}m$ and $l=s+(h-s)/(1+z)$. Then
$$\begin{pmatrix}l&m^T\\m&B\end{pmatrix}\succ0,\qquad 0\le s<h,\quad l\le h.$$
In the paper take $h=K_0/\eta$ for uncharged permeability and viscosity, $F$ the formation factor. Use the stationary-fluid ionic block $D$ at radius $2V_f/S_{\rm wall}$, and convective blocks $v,C$ at radius $\sqrt{8K_0 F}$. The attenuation $f$ and drag $z$ are fitted model inputs. The displayed construction is usable with any inputs satisfying the stated test.

## Why it works

CHECKED. The reference condition gives $C\succeq vv^T/(Fh)$. Hence
$$B-mm^T/h\succeq D/F+f(1-f)vv^T/(F^2h)\succ0.$$
Taking the other Schur complement gives $s<h$. Now the last diagonal interpolation keeps the Schur margin $(h-s)/(1+z)$ strictly positive. It is essential to attenuate the convective cross vector and block together.

## Limits

A free $m$ could have $s\ge h$, making the formula fail. The reference inequality is a sufficient mathematical input here. Its physical derivation and the supplementary calibration were not checked. Of four held-out scans the source reports lower conductivity error with the dynamic radius alone on three. Positivity does not guarantee accuracy.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use. A positive surrogate for a coarse transfer matrix could pass this check and still have uncontrolled trace error. Require a comparison with the fine measure before inferring decay.
