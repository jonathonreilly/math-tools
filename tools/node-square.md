---
name: Packing quadratics into equality at a node
does: Test a whole integer quadratic system by equality of the values of a single regular function on two branches.
use_when: Multiplicative parameters have programmable first and second coefficients on two branches that will be identified.
kind: construction
field: Singular arithmetic curves
status: proved
checked: Codex by hand, the two limits and decoding of coefficients
source: https://hexagonmath.org/2612.08136v1 §2 square and linear form, then proof of the node theorem
found: 2026-12-26
---

## Statement

PROVED, local construction. Let $\mathcal B:\mathbb Z^h\times\mathbb Z^h\to\mathbb Z^s$ be symmetric bilinear, $b\in\mathbb Z^s$. Put $d_i=2^i$ for $0\le i<h$, choose distinct $w_l>2^h$, and an algebraic number $\alpha$ of degree exceeding every position. Write $\sigma(v)=\sum_l v_l\alpha^{w_l}$,
$$
 L=\sum_i x_i\alpha^{d_i},\qquad
 M=\sigma(b)+\sum_{i\le j}y_{ij}\big(\alpha^{d_i+d_j}-\sigma(\mathcal B(e_i,e_j))\big).
$$
At two smooth branches with common residue field containing $\alpha$ in characteristic zero, use a uniformizer $h_*$ on each. Suppose a unit $U$ has expansions $1+2DLh_*+O(h_*^2)$ and $-1-2D^2Mh_*^2+O(h_*^3)$ respectively, $D\ne0$ common. Then
$$
 Z=(U-1)^2(U+1)/(h_*^2 U)
$$
is regular at both. For integer $x$ there exist integer $y$ giving matching values iff $\mathcal B(x,x)=b$, assuming the expansions can be realized for those parameters.

## Why it works

CHECKED. The limits are $8D^2 L^2$ and $8D^2 M$. Distinct unordered pair sums, including doubles, force $y_{ij}=(2-\mathbf1_{i=j})x_i x_j$ by power-basis comparison. The remaining positions read the target. In the paper $Z$ is also rescaled by a common nonzero value and has a term vanishing at both points. Unit products make the first relevant coefficients linear in the exponents.

## Limits

Realizing the units, fixing the parameter and forcing every solution to have this form are separate global requirements. I did not check all irreducibility choices or the decidability comparison. Normalization removes the equality constraint.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A nodal equality can encode unbounded arithmetic complexity but supplies no positive energy estimate.
