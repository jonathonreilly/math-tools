---
name: Polynomial cone generators from one row dependence
does: Certifies a polynomial sign on a strict cone by discarding constraints until the slack variables have one relation.
use_when: A large parametric inequality system has few unknowns and a small degree objective.
kind: computation-to-proof
field: Real algebraic geometry
status: proved
checked: CHECKED by Codex by hand including a polynomial lift via the normal matrix. Did not replay the classification trees.
source: https://doi.org/10.5281/zenodo.25643868 English PDF §6 Lemma 12 pp. 6–7
found: 2026-12-28
---

## Statement

**PROVED.** In a family of constraints $c_i(K)>0$ homogeneous linear in $K\in\mathbb R^n$, choose $n+1$ rows forming a rank $n$ matrix $C$. Write $\alpha_i=(-1)^i\det C_{\widehat i}$ for the signed maximal minors, deleting row $i$. If all nonzero entries have one sign there is no solution. Otherwise form
$$R=\{|\alpha_j| e_i+\alpha_i e_j:\alpha_i>0>\alpha_j\}\ \cup\ \{e_z:\alpha_z=0\}.$$
For each $r\in R$ choose a lift $g_r$ with $Cg_r$ a positive multiple of $r$. If all coefficients of the polynomial $F(\sum_r t_rg_r)$ in the $t_r$ are nonnegative, then $F(K)\ge0$ at every feasible $K$. For polynomial data the generators can be made polynomial on each region of fixed minor signs.

## Why it works

**PROVED.** The image of $C$ is $\alpha^\perp$. For $y=CK\ge0$, send supplies $\alpha_i y_i$ to demands $|\alpha_j|y_j$. An amount $b$ carried from $i$ to $j$ adds $b/(\alpha_i|\alpha_j|)$ times the corresponding pair ray. Zero indices are unrestricted. Thus the rays generate every admissible slack vector and injectivity gives the lift.

**CHECKED.** A convenient explicit lift is $g_r=\operatorname{adj}(C^\top C)C^\top r$. Its image is $\det(C^\top C)r$ since $r$ is in the image. This avoids square-root normalizations and pivot denominators. If $F$ is a rational function, first multiply by a strictly positive common denominator. In the paper the objective is the sum of two three-dimensional Jacobian determinants after elimination. Nonnegativity excludes simultaneous strict stability since each stable real matrix in odd dimension has negative determinant.

**PROVED sign check on each open parameter cone.** Express monomials using integer rays in log coordinates and write the exponentiated ray parameters as $1+p_i$, $p_i>0$. A factor $f$ of unknown sign can sometimes be certified from earlier nonnegative factors $f_t$ by an identity $hf=R+\sum_t M_tf_t$, where $h,R,M_t$ have nonnegative coefficients and $h$ is not the zero polynomial. The multiplier $h$ is then strictly positive. Otherwise branch on the sign or change the selected constraints. This certificate does not automatically extend to $p_i=0$.

## Limits

**CHECKED.** All minors zero gives no certificate. Include parameter strata where signs change or rank drops. The larger cone may include points violating the objective and coefficient positivity is only sufficient. The normal matrix lift can increase degree substantially. Checking $F$ on each ray alone misses mixed terms.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, untested.** In a finite representation cutoff, use this to certify a polynomial inequality in amplitudes constrained by proven homogeneous inequalities. First test whether omitted constraints allow a negative objective on a mixture of two lifted rays. The infinite tail and uniformity would remain open.
