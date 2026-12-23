---
name: Common moving pole in formal perturbation theory
does: Determines all decaying coefficients of two quotients from three low moments.
use_when: Nonlinear forcing produces inverse powers that might be mistaken for independent response parameters.
kind: rigidity
field: General relativity
status: proved
checked: CHECKED by Codex, formal division and residue recurrence by hand
source: https://arxiv.org/pdf/2612.33230v1#page=19 (§6.2 and Appendix A.4, PDF pp. 14–15 and 19–20)
found: 2026-12-22
---

## Statement

PROVED algebraic step. Work over $\mathbb C$ in formal amplitudes $\epsilon$ (one or finitely many). Suppose $Z,V$ are series with polynomial coefficients in $z$, $Z_0=(z-z_0)/M$, $M\ne0$. Expand $1/Z$ and $V/Z$ first in amplitudes, then at $z=\infty$. Write $m_j,e_j$ for their respective coefficients of $z^{-1-j}$. For every $j\ge0$,
$$m_j=m_0(m_1/m_0)^j,\qquad e_j=e_0(m_1/m_0)^j.$$

## Why it works

CHECKED. Solve recursively for $Z(z_*)=0$ using the unit slope $1/M$. Subtract this value from each polynomial and divide by $z-z_*$ to get $Z=(z-z_*)D$ with constant-order $D_0=1/M$. Both $D^{-1}$ and $VD^{-1}$ remain polynomial coefficientwise. Dividing each by $z-z_*$ leaves just its value at $z_*$ as the residue. Expand the one pole geometrically. Since $m_0$ has constant term $M$, $z_*=m_1/m_0$.

## Limits

A second pole or logarithmic terms can invalidate the conclusion. The paper argues polynomiality from the Ernst linear system with regular axes, nondegenerate horizon, static axisymmetric forcing and orderwise growth assumptions. I did not audit that analytic continuation. Its subtraction prescription matters. Matching to an effective worldline theory beyond linear order remains separate.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A transfer resolvent with two distinct contributing eigenvalues already violates the single-pole premise.
