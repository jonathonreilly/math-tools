---
name: Column oscillation pays for ratio curvature on a simplex
does: Certifies strict convexity of entropy plus an asymmetric sum of ratios in quadratic time.
use_when: Tangent perturbations have zero total mass and each denominator is a positive weighted average.
kind: bound
field: Thermodynamics
status: proved
checked: CHECKED by Codex by differentiating each quotient twice and using the tangent norm duality. No Lean replay.
source: https://doi.org/10.5281/zenodo.25652693 §§2.2–3.2 pp. 4–6 Definitions 2.7 and 3.1, Theorems 2.12 and 3.3–3.4
found: 2026-12-26
---

## Statement

PROVED. On the open probability simplex let \(G_{ki}>0,\ \tau_{ki}\in\mathbb R\) be fixed \(n\times n\) tables. Put \(D_i=\sum_k x_k G_{ki}\), \(r_i=\sum_k x_k G_{ki}\tau_{ki}/D_i\). For a column write \(\operatorname{osc}\) for its range and \(m_i=\min_k G_{ki}\). Set
\[
d=\max_i\frac{\operatorname{osc} G_{\cdot i}}{2m_i},\qquad
b=\max_{i,\ t\in\{\min_k\tau_{ki},\max_k\tau_{ki}\}}
\frac{\operatorname{osc}_k[G_{ki}(\tau_{ki}-t)]}{2m_i}.
\]
For \(F=\sum x_i\log x_i+\sum x_i r_i\) and \(\sum v_i=0\),
\(D^2F[v,v]\ge[1-2(1+d)b]\|v\|_1^2\).
Thus \(2(1+d)b<1\) suffices for strict convexity. No symmetry assumption.

## Why it works

CHECKED. Write \(a_i=D_i'[v]/D_i,\ h_i=r_i'[v]=\sum v_kG_{ki}(\tau_{ki}-r_i)/D_i\). The two signs of \(v\) have equal mass, so \(|v\cdot y|\le\|v\|_1\operatorname{osc}(y)/2\). The shifted column range is a maximum of affine differences in the shift, hence convex. Since \(r_i\) is a weighted mean, the two endpoints suffice. This bounds \(|a_i|,|h_i|\) by \(d\|v\|_1,b\|v\|_1\). The quotient derivative gives \(r_i''=-2a_i h_i\). The excess curvature is \(2\sum(v_i-x_i a_i)h_i\), of absolute value at most \(2(1+d)b\|v\|_1^2\). Weighted Cauchy–Schwarz gives \(\sum v_i^2/x_i\ge\|v\|_1^2\).

## Limits

The ideal constant is sharp, for example at \(x=(1/2,1/2),v=(1,-1)\). The excess estimate can be loose, especially with small column minima. Failure of the test does not imply phase separation. Variable tables need extra derivatives.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. Test any proposed positive coarse variational formula for exact ratio structure. If normalized column minima tend to zero while the numerator oscillation stays fixed, this bound loses uniformity. Convexity alone would still leave the finite-volume pressure difference open.
