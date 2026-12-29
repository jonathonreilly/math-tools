---
name: Positive quadratic lift with a nondegenerate clock
does: Convert signed bounded dynamics into positive quadratic dynamics while preserving exactly which readout can approach zero.
use_when: A reduction must handle every positive initial condition and preserve infinite forward time.
kind: construction
field: Polynomial differential equations
status: proved
checked: Codex checked the damping coefficient, reciprocal clock and unrestricted lift by hand.
source: https://doi.org/10.5281/zenodo.25646724 §§5.1–5.2, pp. 11–14, Lemmas 5.1–5.2
found: 2026-12-26
---

## Statement

PROVED. Assume \(y'=F(y,s),\ s'=s y_n\), \(n\ge1\), rational quadratic or lower degree \(F\), has bounded global forward solutions for all real \(y(0)\) and \(s(0)>0\). Write \(y=P-N\), split the expanded \(F=F^+-F^-\) by coefficient sign, and use
\[
 P_i'=1+F_i^+-L P_iN_i,\quad N_i'=1+F_i^--L P_iN_i .
\]
Take \(C=2n+\) sum of the coefficients of both nonnegative parts and \(L=4nC+1\). Keep the \(s\) equation in the new variables. Every positive start gives a bounded global positive solution. Each rail has positive infimum and \(s\) is unchanged. Every old start lifts by adding one to each signed part.

For this positive system \(Y'=Q(Y)\), set \(R=(H,X)\), \(T=H+\sum X_i\), \(D_0=0,\ D_i=H^2 Q_i(X/H)\). Choose \(M\) one plus the sum of all positive coefficients of the \(D_i\). Use \(\dot R_i=R_i(1-MT)+D_i\). Then \(X/H=Y(\tau)\) with \(\dot\tau=H\) bounded above and away from zero on each orbit. Persistence transfers both ways.

## Why it works

CHECKED. With \(S=\sum(P_i+N_i)\), the identity \(4P_iN_i=(P_i+N_i)^2-y_i^2\) gives
\(S'\le C(1+2s^2)+(L/2)\|y\|^2-S^2/(2n)\).
Thus each rail \(W\) has \(W'\ge1-L(\sup S)W\). For the second lift \(\dot T\le T-T^2\) and every loss contains its own coordinate. Differentiate the ratios, then use \((1/H)'=-1/H+M(1+\sum Y_i(\tau))\). Bounds on the original trajectory apply before proving the clock is onto.

## Limits

Bounds depend on the initial data. This argument preserves a lower-limit question. Periodic-orbit stability needs a separate construction. The paper's graph reductions were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. Orbit-dependent time comparisons are insufficient for a uniform transfer gap.
