---
name: Weighted signs in a Rayleigh inequality
does: Bounds covariance of two coordinate products by the largest single cross correlation at a cost depending only on total degree.
use_when: The generating polynomial is multiaffine and stable and the comparison polynomial factors across the cut.
kind: bound
field: Ferromagnetic spin systems
status: proved
checked: Read the sign induction and checked the factorial sum by hand. The stability input is cited. The cube test is a separate hand calculation.
source: https://doi.org/10.5281/zenodo.25684615, Goel, Theorem 2.1 and Lemma 2.2
found: 2026-12-27
---

## Statement

PROVED in the paper. On a finite graph let $s_x$ be unit vectors in $\mathbb R^N$, $N\ge2$, distributed by product uniform measure times a normalized $\exp(\sum_{xy} b_{xy}s_x\cdot s_y)$ with finite $b_{xy}\ge0$. There is no field. Label coordinate factors by disjoint nonempty sets $I,J$, allowing repeated sites and coordinates. For $U_D=\prod_{i\in D}s_{x_i,a_i}$ and $n=|I|+|J|$,
$$
|\operatorname{Cov}(U_I,U_J)|\le64^n n!\max_{i\in I,j\in J}|E(s_{x_i,1}s_{x_j,1})|.
$$

## Why it works

Use $C_i=v_i\cdot s_{x_i}-\mathrm i s_{x_i,1}$ for real $v_i\perp e_1$, $|v_i|\le1$. Each coordinate is a combination of such letters of absolute coefficient sum one. CITED Lee–Yang theory gives real stability of $E\prod(1+z_i C_i)$. Keep one variable on each side. The Rayleigh inequality $AB\ge PH$ for $P+z_a A+z_b B+z_a z_b H$ holds at all real remaining variables. Subtract the equality for the product of the marginals. Move the highest covariance coefficient $d$ times the remaining monomial times $P$ to the left. The right consists of four products of bounded-coefficient polynomials and lower differences. Set each remaining variable to $\epsilon_i/2$ for independent signs, average against $1+\operatorname{sgn}(d)\prod\epsilon_i$ and divide by $2^{2-n}$. For $n>2$ the left is at least $|d|/2$. Only equal and complementary subsets survive in each product. Induction costs at most $\sum_{j\ge1}(1+2^j)/(64^j j!)+2/(64n)<1/8$ of the target per product. Invariance starts the two-letter case.

## Limits

Growth in degree precludes arbitrary sums without additional estimates. A decay rate for one component is a separate input. Real stability is stronger than positivity of the measure.

## Tried on

- Yang–Mills (2026-12-27), CHECKED. Failed for individual plaquette traces. On an elementary cube in independent Haar SU(2) links the normalized traces have every nonempty proper joint product of mean zero, by a boundary edge. All six together have mean $2^{8-12-6}$ by Haar pairings, violating a bound by cross pairs. The resulting diagonal polynomial $1-2^{-10}z^6$ also fails stability. Test any replacement on this surface first.

