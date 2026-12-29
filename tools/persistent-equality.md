---
name: Persistent coordinate equality forces an autonomous subsystem
does: Detects a closed block of equations by differentiating two solution branches with shared coordinates.
use_when: Independent constant and diagonal perturbations are available and coincidences defeat generic arguments.
kind: rigidity
field: Polynomial dynamics
status: proved
checked: CHECKED by Codex by hand using block inversion and the rank-one determinant identity. No enumeration replay.
source: https://doi.org/10.5281/zenodo.25643868 English PDF §6 Theorem 10 p. 6 and Lemma 14 pp. 7–8
found: 2026-12-28
---

## Statement

**PROVED for the paper's three-variable quadratic class. CHECKED general form.** For $F(z)=u-\operatorname{diag}(d)z+\sum_r k_r\delta_r z^{a_r}$ with fixed real columns, nonnegative integral exponents and independently variable positive coefficients $u_i,d_i,k_r$, let two distinct positive zeros have invertible Jacobians. After an arbitrarily small parameter perturbation there are two nearby such zeros $x,y$ whose set $E=\{i:x_i=y_i\}$ is empty or autonomous. That is, if $\delta_{re}\ne0$ for some $e\in E$, then $(a_r)_j=0$ for all $j\notin E$.

If both zeros are strictly stable (all Jacobian eigenvalues have negative real part), this can be preserved. In degree at most two, after freezing the common coordinates the remaining system must contain at least two distinct quadratic monomials with nonzero vector coefficients.

## Why it works

**PROVED.** Continue the branches by the implicit function theorem. In an arbitrarily small open parameter ball minimize the number of shared coordinates. All other differences persist locally, so minimality makes every equality in $E$ persistent on a neighborhood. For $e\in E$ let $w,w'$ be row $e$ of the two inverse Jacobians. Differentiation in $u_j$ gives $w_j=w'_j$, and in $d_j$ gives $x_jw_j=y_jw'_j$. Thus $w_j=0$ off $E$. The same block of the Jacobian vanishes by triangular inversion. Vary $k_r$ alone while compensating with $u$ to keep $x$ fixed. This isolates $\delta_{re}\partial_j x^{a_r}=0$. Positivity excludes the variable $j$ from that monomial.

**CHECKED.** The complementary Jacobian blocks inherit strict stability. In a quadratic system the average of the two Jacobians kills the difference of the roots by the exact midpoint formula. With at most one quadratic monomial the Jacobians differ by rank at most one. The determinant is affine on their segment by multilinearity, so the two endpoint determinants sum to zero. Strict stability gives both the same nonzero sign.

## Limits

**CHECKED.** Tied constants or restricted perturbations can prevent isolation. The result is local on the two branches, and coincidences at the initial parameter may disappear. Degenerate zeros need another method.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No direct use. Equalities imposed by gauge symmetry persist under restricted variations, so independent perturbations would need their own justification.
