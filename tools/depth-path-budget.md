---
name: Summable path budgets for one-sided propagation
does: Confine every significant path of an infinite matrix product using only lower propagation bounds and the two endpoints.
use_when: Intermediate indices are unbounded on both sides and truncating each factor separately loses the direction of propagation.
kind: multiscale
field: Operator theory and arithmetic cohomology
status: proved
checked: Codex checked the path budget, the two subpath inequalities and logarithm absorption. The categorical tameness conclusions are outside this check.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L22108-L22235 (Synthetic III, §38, multiplication and approximation for depth matrices)
found: 2026-12-27
---

## Statement

**PROVED** in the rank setting. **CHECKED** scalar-cost formulation. Index matrices by integers. Use a complete separated rank metric with subadditivity and \(\rho(fg)\le\min(\rho(f),\rho(g))\). For a parameter \(n\ge1\) sum at most \(M\) products of positive lengths \(\le P(n)\), with \(\log(2M)\le P(n)\) for a fixed increasing polynomial. Assume for each step \(a\to b\) of rank \(>e^{-u}\), \(u\ge1\),
\[
 b\ge s a-P(n+u+\log(1+|a|)+\log(1+|b|))
\]
for some allowed positive slope \(s\). All contiguous products of allowed slopes and their reciprocals are \(\le P(n)\). Arbitrary subsets of paths may be retained. For endpoints \(i,j\), the sum converges absolutely in rank. Omitting paths outside
\[
 \max |v|\le P_1(n)(|i|+|j|)+P_1(n+u+\log(1+|i|)+\log(1+|j|))
\]
costs at most \(e^{-u}/2\) for some polynomial \(P_1\) depending only on the bounds. If the entry has rank \(>e^{-u}\), a retained path inside has rank at least \(\exp[-P_2(n+u+\log(1+|i|)+\log(1+|j|))]\).

## Why it works

**CHECKED.** Give each path the allowance
\[
 \frac{e^{-u}}{2M}\prod_{\text{internal occurrences }v}\frac{1}{8(1+|v|)^2}.
\]
The one-index weights sum to less than one. Above its allowance a path forces each step above the same threshold. With \(V=\max|v|\), the negative log threshold is polynomial in \(n+u+\log(1+V)\). From \(i\) to an intermediate index obtain a lower bound. From there to \(j\) divide by the positive slope product for an upper bound. Suffix products control the accumulated errors. Thus \(V\le P(n)(|i|+|j|)+Q(n+u+\log(1+V))\). Absorb the last logarithmic power using \(C\log^d(1+V)\le V/2+C_d'\). Only finitely many paths can beat their allowances, which proves both summability and the witness assertion.

## Limits

A total slope bound alone allows a huge excursion followed by its inverse. Norms of arbitrary matrix products do not obey rank contraction. **CITED** Synthetic II supplies the coefficient rank infrastructure. This extraction uses none of the later Selmer comparisons.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), untested.** Try a representation cutoff with depth the spin index on a transfer path. First check polynomial bounds on every intermediate scale ratio and decay of rank for large downward jumps. Small coefficients can have full rank. This would control truncation, not the spectral gap.
- **ARGUED · Euler regularity, untested.** Frequency cascades are a possible analogy only if a compositional cost survives the nonlinear interactions.
