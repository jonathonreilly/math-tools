---
name: Reading split rates from a two-window response
does: Recovers all rates of an autonomous branching flow from any open arc of its nonconstant response curve.
use_when: Paired binary observations reveal a normalized overlap but neither population size nor a branching label.
kind: rigidity
field: Branching and renewal processes
status: proved
checked: Codex checked uniqueness, the parity signs and the gap between exact identification and stability.
source: https://doi.org/10.5281/zenodo.25647342 §22, Theorem 30, pp. 71–73, equation (134).
found: 2026-12-26
---

## Statement

PROVED (deterministic inversion). Suppose \(c_j\ge0,\ 0<\sum_{j\ge2}(j-1)c_j<\infty\), and
\[
 y(0)=2,\quad y'(v)=\sum_{j\ge2}c_j[1-y(v)-(1-y(v))^j].
\]
Assume some even rate is positive. Exact knowledge of \(y\) on any open interval of positive times uniquely determines all \(c_j\). In the paper's scaling models \(y(-\log s)\) equals two minus the limiting probability of a second hit conditional on a first, at lag \(R^s,\ 0<s<1\).

## Why it works

CHECKED. At \(y=2\) each even rate contributes \(-2c_j\), each odd rate zero. Thus the stated nonconstant-arc condition requires **some even rate**. With this additional hypothesis the trajectory enters \(1<y<2\), where every nonzero term is negative. Invert the arc, write \(w=1-y\), and analytically continue \(y'(v(w))\) inside \(|w|<1\). The coefficients at \(w^j,\ j\ge2\), are \(-c_j\).

## Limits

CHECKED counterexample to dropping nonconstancy outside the paper's models. Rates supported only on odd indices give the same constant trajectory for all choices. The source obtains a negative initial derivative from its branching mechanism. Analytic continuation is not uniformly stable. I did not check all renewal approximations or statistical rates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. First test whether two separated defect events close under a single autonomous scalar flow. Signed or multiple-channel responses break the inversion.
