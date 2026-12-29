---
name: Paying for released signs with log determinant curvature
does: Preserve simultaneous entropy constraints when averaging the two outcomes of an adaptive sign choice.
use_when: A parent relaxation must absorb one or two new squares for every principal submatrix.
kind: bound
field: Semidefinite rounding
status: proved
checked: Whitening constants and two-sign budget by Codex
source: https://hexagonmath.org/2612.07877v1 §3, Ordered pairs and the deterministic halving step, Logarithmic determinants and averaging lemma
found: 2026-12-26
---

## Statement

PROVED. Each symbol $e$ has two distinct positions $a_e,b_e$ in a list, all positions disjoint. For $F$ a subset of symbols use $K_F$ on their endpoints. Two children have real positive semidefinite correlation matrices $K^\pm$ with unit diagonal, real variables $z_e^\pm$, and a common free set $U$. For either child and every $F$ assume
$$\sum_{e\in F\cap U}z_e^2\le16\log\det(I+K_F).$$
For at most two additional symbols outside $U$ assume $z_e^\pm=\sigma_e^\pm(1-K^\pm_{a_e b_e})$ with $\sigma_e^+=-\sigma_e^-\in\{-1,1\}$ for each. Then coordinatewise averages obey the same inequalities after adding those symbols to $U$.

## Why it works

Write $H=I+(K_F^++K_F^-)/2$, $D=(K_F^+-K_F^-)/2$, $W=H^{-1/2}DH^{-1/2}$. Since $I\pm W>0$, the log determinant at the parent exceeds the child average by $-\tfrac12\log\det(I-W^2)\ge\|W\|_F^2/2$. CHECKED. $H_{ii}=2$ implies $|D_{ij}|\le2\|W\|_F$. Each new averaged variable is a signed entry of $D$. Two squares cost at most $8\|W\|_F^2$, covered exactly by 16 times the gap. Old squares use convexity.

## Limits

The claim covers this family of constraints only. Other feasibility conditions and the initial value of the optimization require separate arguments. Releasing $k$ signs by this estimate costs a factor $8k$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth testing for a binary split of positive boundary Gram matrices. Compare the sum of squared changes with the normalized determinant loss before summing over scales. If the determinant cost scales as boundary area or normalization amplifies rare sectors, this does not pay for an order-one pressure difference.
