---
name: Delayed superlinear excursion test
does: Turn a recurrent power excursion and a one-sided drift into a geometric bound on survival.
use_when: Subcritical stretches slow a scalar process without erasing gains and average exponents mislead.
kind: bound
field: Random ordinary differential equations
status: proved
checked: CHECKED by integration and conditional iteration, including equality at the endpoint.
source: https://doi.org/10.5281/zenodo.25652098 pp. 6–7, intermittent superlinearity, Lemmas 1–3 and theorem (b)
found: 2026-12-26
---

## Statement

PROVED. Consider a maximal nonnegative absolutely continuous solution of \(y'=k(1+y^{m(t)})\), \(k>0,\ y(0)\ge0\), with bounded nonnegative right-continuous random exponent, using \(y^0=1\). Assume continuation while bounded. Fix \(\mu>1,\Delta>0\), and put
\[
 Y=\max(1,[k(\mu-1)\Delta]^{-1/(\mu-1)}),\qquad t_0=Y/k .
\]
On each consecutive \(\Delta\)-window starting at \(t_0\), assume conditional probability at least \(q>0\) given the past that \(m\ge\mu\) throughout. For explosion time \(T\),
\(\Pr(T>t_0+n\Delta)\le(1-q)^n\) and \(\mathbb ET\le t_0+\Delta/q\).

## Why it works

CHECKED. Unless already exploded, \(y(t_0)\ge Y\). During a successful window \((y^{1-\mu})'\le-k(\mu-1)\), so no finite positive value can persist through its endpoint. The probability of failing all first \(n\) windows obeys the bound by successive conditioning. Integrate the step bound. Independence is unnecessary.

## Limits

A state known to start a window below threshold can preclude a full high window even in an irreducible continuous-time Markov chain. Require the conditional bound, or allow a lead-in followed by a high subinterval. No check of the proposed physical cascade.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A recurrence of favorable blocks is insufficient if an intervening block can undo contraction.
- Navier–Stokes regularity (2026-12-26). ARGUED, untested as a diagnostic. An upper differential inequality for enstrophy has the wrong direction and dissipation can reset the state.
