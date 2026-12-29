---
name: An exact slow orbit for alternating normalization
does: Produce finite-iteration counterexamples to small column gain, including after stacking and positive perturbation.
use_when: A matrix is made row stochastic by a fixed number of column-then-row normalizations.
kind: counterexample
field: Matrix scaling
status: proved
checked: CHECKED by Codex by solving the recurrence and kernel-checking the support obstruction and cleared update
source: https://hexagonmath.org/2612.07142v1 §4, exact star trajectory and positive witnesses
found: 2026-12-26
---

## Statement

PROVED. For \(n\ge2\) start with ones on the diagonal and first column and zeros elsewhere. Normalize columns to sum one, then rows to sum one, repeating \(t\ge1\) times. Write \(S(a)=aI+(1-a)\mathbf1 e_1^T\). The result is \(S(nt/(nt+1))\). Its \(L\)-th power, \(L\ge1\), has first column sum
\[
 1+(n-1)\left[1-\left(\frac{nt}{nt+1}\right)^L\right].
\]
CHECKED. Any strict lower bound below this value is also achieved by strictly positive initial matrices for fixed \(n,t,L\).

## Why it works

CHECKED. After one step \(a=n/(n+1)\). The exceptional column sums to \(1+(n-1)(1-a)\), the others to \(a\). Normalizing gives \(1/(1-a')=1/(1-a)+n\). The rank-one part is idempotent, so \(S(a)S(b)=S(ab)\). Every denominator along a fixed orbit is positive. Replace all zeros by a sufficiently small positive number and use continuity.

## Limits

CHECKED correction. The source's total-support assertion for the boundary matrix is false in the usual sense. Row one must take column one in any perfect matching. No off-diagonal entry of that column lies on a positive permutation diagonal. The recurrence survives. The positive perturbation need not be uniform in depth. [Scaling.lean](../work/Scaling.lean) checks the obstruction for every finite size and the cleared update. See the [kernel log](../work/Scaling.log). I did not rerun the paper's hardware experiments or Lean artifacts.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. This is a warning about finite alternating normalization, not a statement on eigenvalue decay of one fixed positive self-adjoint Wilson operator.
