---
name: Central localization of fibre norms
does: Upgrade joint moment control and localized supremum bounds to uniform norm convergence over traces.
use_when: Moving spectral outliers may escape tests at each fixed fibre of a continuous bundle.
kind: comparison
field: Operator algebras
status: proved
checked: Codex checked the compactness proof and the role of the centre in the abstract criterion.
source: https://arxiv.org/abs/2612.40162 §4.1 p. 18, Proposition 4.9
found: 2026-12-26
---

## Statement

CHECKED abstraction of the PROVED argument. For compact Hausdorff $K$, let $x_{i,t},x_t$ be uniformly bounded elements in possibly different unital C*-algebras with faithful tracial states at each $t\in K$ and net index $i$. Write $n_i(t)=\|x_{i,t}\|$, $n(t)=\|x_t\|$. Suppose $n$ and all target moments of $x_t^*x_t$ are continuous, all corresponding moments converge uniformly on $K$, and for every $0\le f\le1$ continuous,
\[
\limsup_i\sup_t f(t)n_i(t)\le\sup_t f(t)n(t).
\]
Then $n_i\to n$ uniformly. The paper takes $x$ to be a *-polynomial evaluated at fixed coefficients and a new free Haar unitary in each reduced tracial free product. Central scalar functions turn a global upper estimate for polynomials into the displayed tests.

## Why it works

CHECKED. On a subnet with discrepancies bounded away from zero choose offending points $t_i\to t$. The lower limit is at least each target $2k$-norm at $t$ and thus at least $n(t)$ by faithfulness. For the upper limit choose a continuous bump equal to one around $t$ and supported where $n<n(t)+\epsilon$. The weighted supremum test then gives $n(t)+\epsilon$.

## Limits

Moments alone miss a rank-one projection in growing matrices with normalized trace. The global norm alone cannot locate the worst fibre. No convergence rate. I did not rebuild the cited free-product continuity theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a diagnostic for S1f. Apply to a centred positive-time operator in a continuous family of phases only if faithful probes and central tests survive the limit. Kill it if an excited direction becomes invisible to the scalar probes, or if bump functions in the phase variable are unavailable. It transfers a norm estimate and cannot create a strict contraction.
