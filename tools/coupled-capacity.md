---
name: Matroid face coupling for determinant averages
does: Lower-bound a random basis determinant by a fractional capacity with an explicit relative entropy penalty.
use_when: A high-rank basis is sampled but only subsets of size equal to the vector dimension contribute.
kind: bound
field: Matroid optimization
status: proved
checked: Codex checked tight-face saturation, coefficient extraction and all exponential factors.
source: https://arxiv.org/pdf/2612.36209v1 pp. 7–10, Lemma 3.4 and Theorem 5.1
found: 2026-12-28
---

## Statement

PROVED · For a finite matroid of rank $r\ge d\ge1$ on $E$, let $x$ be a convex combination of basis indicators, $\alpha$ a convex combination of independent $d$-set indicators. Require $\alpha_i=0$ when $x_i=0$, and $\sum_{i\in B}b_i\le d$ for each basis $B$, with $b_i=\alpha_i/x_i$ and $0/0=0$. Let $\mu$ have basis marginals $x$. Let $\nu$ be a basis law whose generating polynomial $\sum_B\nu(B)y^B$ is completely log-concave (each iterated nonnegative directional derivative, including order zero, is zero or log-concave on the positive orthant). For real $v_i\in\mathbb R^d$ put $p(y)=\det\sum_i y_iv_iv_i^T$. Then
$$\mathbb E_\nu p(1_B)\ge e^{-2d-D_{\rm KL}(\mu\Vert\nu)} x^\alpha\inf_{y>0}p(y)/y^\alpha.$$
Here $y^\alpha=\prod y_i^{\alpha_i}$, $0^0=1$, and absent support gives infinite relative entropy.

## Why it works

CHECKED · Maximizing $\sum\alpha_i\log x_i$ on the base polytope enforces the coupling by first variation. Since $b\cdot x=d$, each basis used by $\mu$ is tight. Also $b_i\le1$, since on the top positive level set $U$ the greedy rank bound is tight, so $b_{\max}r(U)=\alpha(U)\le r(U)$.

Put $q(y)=\mathbb E_\nu e_d(y_B)$ for the elementary symmetric sum. CITED · The elementary symmetric capacity inequality on a tight basis gives $e_d(y_B)\ge\prod_{i\in B:b_i>0}(y_i/b_i)^{b_i}$. Jensen after changing law gives $\inf q(y)/y^\alpha\ge e^{-D_{\rm KL}}x^\alpha/\alpha^\alpha$. In disjoint variables multiply by $p^\vee(w)=w^E p(1/w)$, where $w^E=\prod_i w_i$. The full mixed derivative $\prod_i(\partial_{y_i}+\partial_{w_i})$ at zero selects exactly matching subsets by Cauchy–Binet. The second capacity at $1-\alpha$ equals that of $p$ at $\alpha$ by inversion. CITED · Complete log-concavity by differentiation and stability, and the Anari–Oveis Gharan–Vinzant bound (Theorem 2.4) supply $\alpha^\alpha e^{-2d}$ times the product of capacities, canceling the denominator.

## Limits

A marginal match alone does not confer complete log-concavity. The penalty is exponential in $d$, even for zero divergence. I did not verify the external-field solver or the randomized counting guarantee.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. Paying $2d$ in log pressure for a determinant of growing dimension would swamp a fixed defect tolerance unless a common extensive term canceled exactly.
