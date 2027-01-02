---
name: Three grids for a signed covariance tail
does: Recover a variance rate from one- and two-block variances with error paid at one separation.
use_when: Whole windows satisfy likelihood bounds but summing pointwise covariance bounds loses the scale.
kind: bound
field: Stationary processes
status: proved
checked: CHECKED by hand the path deletion, grid multiplicities and limiting bounds. Full variance theorem not independently reproved.
source: https://hexagonmath.org/2612.09450v1 Thm 2.1, Prop 2.2 and Cor 2.3, pp. 4–6
found: 2026-12-29
---

## Statement

PROVED. Let a stationary sequence of centered real variables have finite variance \(Q\). For finite ordered windows at lag \(k=\min R-\max L\ge1\), require their joint law between \(e^{\pm h(k)}\) times the product of the marginals, with \(0\le h(k)\le H<\infty\) nonincreasing. Write \(v_j=\operatorname{Var}(\sum_{i=1}^j X_i)/j\). Set
\[
 U(x)=(2x-x^{-1})x^4,\qquad L(x)=\max\{(2/x-x)x^{-4},x^{-5}/(16x^2+16)\}.
\]
For \(m\ge1,\ c=e^{h(m+1)},d=e^{h(2m+1)}\), every cluster value \(v'\) satisfies
\[
 2L(c)v_{2m}-U(d)v_m\le v'\le2U(c)v_{2m}-L(d)v_m .
\]
If \(h(k)\to0\), \(v_j\to v\) with \(|v-(2v_{2m}-v_m)|\le C_H h(m+1) Q\).

## Why it works

PROVED. The adjacent-window theorem puts normalized variance between \(L(C)Q\) and \(U(C)Q\) at factor \(C\). Delete partial-sum vertices in increasing height order, ties by index, when enclosed by higher-ranked neighbors. CHECKED. Removing a valley of left and right heights \(l,r\) loses \(l^2+r^2-(l-r)^2=2lr\). The paper compares first-ascent contributions across each cut with independent ones, leaving the two record processes.

Split length-\(m\) cells by index mod three, giving totals \(Z_i\). Add variances of all three pair sums \(Z_i+Z_j\), subtract the three single variances. Each pair grid consists of length-\(2m\) cells separated by \(m\) sites, each single grid skips \(2m\). CHECKED. Their total occupied fractions are two and one. Detached ends vanish at fixed \(m\) by Cauchy–Schwarz. Use opposite sides of the variance bounds for the subtracted terms. Both constants equal one at unity and vary by \(O_H(h)\).

## Limits

The signed tail can be small with large individual covariances. A two-site bound does not give the window hypothesis. The estimate by itself gives no exponential rate.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested as a diagnostic. Apply to a smeared action observable on a stationary long cylinder, using physical-sized cells. Kill if the full adjacent-window likelihood factor diverges with the cutoff. Even a variance estimate for one observable misses other transfer modes.
