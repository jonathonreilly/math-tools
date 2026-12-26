---
name: Rank loss from integer bidegrees
does: Upper-bound a differential operator rank by the aggregate distance of factor degrees from their proportional splits.
use_when: The factors commute after substitution and their coefficients are unrestricted.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex derived a finite-parameter version using the exact first binomial ratio.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Homogeneous-depth-five-lower-bounds-for-iterated-matrix-multiplication-September-25-2026/Homogeneous-depth-five-lower-bounds-for-iterated-matrix-multiplication-September-25-2026.pdf §§2–3, product rank and integer degree estimates
found: 2026-12-26
---

## Statement

PROVED in a tuned regime. CHECKED finite version. Over any field take disjoint variable sets $V,U$ of sizes $v\ge2,u\ge1$. Let $g=\prod Q_j$, homogeneous factors of positive degrees $e_j$ totaling $n=k+m$, $k,m>0$. Extract bidegree $(k,m)$, substitute derivatives for $V$ and multiplication for $U$, and restrict the resulting operator to bidegree $(a,b)$, $a\ge k,b\ge1$. Write $D=\binom{v+a-1}a\binom{u+b-1}b$, $A=a/(a+v-1)$, $\rho=k/m$, $\lambda=k/n$, $q=A^{(1+\rho)/2}$. If $b/(b+u)\ge A^\rho$, the rank is at most
$$D\prod_j\sum_{i=0}^{e_j} q^{|i-\lambda e_j|}.$$

## Why it works

CHECKED. For a contributing split $i_j$ the deviations $\delta_j=i_j-\lambda e_j$ sum to zero. Apply the positive deviations first. If their combined bidegree is $(I,J)$ the intermediate dimension divided by $D$ is at most $A^I(1+u/b)^J$ by successive binomial ratios. Now $I-\rho J=(1+\rho)\sum|\delta_j|/2$. Sum ranks, dropping the split constraint at the end. The paper uses $a/(a+v)$ with a factor two for large $n$.

PROVED. If $q\le1/2$, each inner sum is at most $q^d(1+4q^{1-2d})$ for $d=\mathrm{dist}(\lambda e_j,\mathbb Z)$ by two geometric tails. For $\lambda$ just below $1/2$, keep this correction inside the sum of logarithms for small even degrees. A constant loss per factor can consume the saving.

## Limits

A large factor may have an integral split. The circuit argument expands one such factor into bottom products and pays for the number of summands. Substitution must commute. Positive characteristic can lower the target rank. I did not verify the final circuit-size constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A small operator rank alone cannot control normalized excited trace. Two equal leading eigenvalues already defeat that inference.
- General arithmetic circuit lower bounds (2026-12-26) · ARGUED, open. Test whether cutting to a sum of products preserves more discrepancy than the logarithm of the expansion count.
