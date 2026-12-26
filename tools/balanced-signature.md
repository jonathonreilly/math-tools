---
name: One positive eigenvalue after balanced pair summation
does: Sum complementary integer coordinates while preserving quadratic addition or removal tests.
use_when: An elimination must respect both an upper capacity and a fixed total without binomial factors.
kind: algebraic
field: Discrete log concavity
status: proved
checked: CHECKED by Codex by expanding the cumulative correction and treating the null axes
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Common-Integer-Polymatroid-Bases-with-Binary-Capacities-October-5-2026/polymatroid-fpras.pdf §3, balanced summation for a general positive weight | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-FPRAS-for-Cell-Bounded-Contingency-Tables-September-24-2026/main.pdf §3, integer signature under balanced summation | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Uniform-Sampling-of-Contingency-Tables-with-Arbitrary-Margins-September-24-2026/main.pdf §3, laminar factors and pair summation
found: 2026-12-22
---

## Statement

PROVED · On a nonempty integer slice $0\le z_i\le m_i,\ \sum z_i=r$ of a finite box of nonnegative integral capacities, let $F>0$, extended by zero off the slice. For every box-valid display $z$ of total $r+2$, assume
$$
 [F(z-e_i-e_j)]_{ij}
$$
has at most one positive eigenvalue, including actual twice-removed values on the diagonal. For disjoint pairs of equal capacities $M_t\ge1$ sum over each $(k_t,M_t-k_t)$ with coefficient one. The same property holds on the remaining slice of total $r-\sum M_t$, wherever nonempty. Likewise for addition at total $r-2$, separately. Fixing coordinates is allowed. Strict positivity may be replaced by a limit of weights obeying these hypotheses.

PROVED · One source of both tests is $\prod_G\psi_G(z(G))$ on the slice, with $G$'s nested or disjoint and each $\psi_G$ positive log-concave on the integers. Divide out the one-step factors. Each normalized entry is a product of ratios $\gamma_G\le1$ over sets containing both indices. Telescoping over ancestors gives the all-ones matrix minus $\sum_G(1-\gamma_G)\prod_{H\supsetneq G}\gamma_H\,1_G1_G^t$. Invalid diagonals subtract more.

## Why it works

CHECKED · For one pair use displays $(z,k,M-k)$. Write $V_k$ for the old-old block, $S_l(i)=F(z-e_i,l,M-1-l)$, $u_k=F(z,k-1,M-1-k)$. The last two columns above their diagonal block are $S_{k-1},S_k$, and the lower block has entries $u_{k-1},u_k,u_k,u_{k+1}$. Test $a$ orthogonal to $\sum_l S_l$. For $1\le k<M$ put $g_k=\sum_{l<k}a^tS_l/u_k$ (sum from zero), zero otherwise. Then $a^tS_l=u_{l+1}g_{l+1}-u_lg_l$.

For $v=(a,g_k,-g_k)$ project in the displayed form onto either last axis with positive square. Its orthogonal complement is nonpositive. This bounds the square of $v$ by $u_{k-1}(g_k-g_{k-1})^2+u_{k+1}(g_k-g_{k+1})^2$. If both squares vanish and $M\ge2$, use the sum of the axes, of square $2u_k>0$. Expansion yields
$$
 a^tV_ka+2u_kg_k^2-u_{k-1}g_{k-1}^2-u_{k+1}g_{k+1}^2\le0 .
$$
Sum over $k$. For $M=1$ both old blocks share the same coupling column $S_0$ to a null axis. They are nonpositive on its perpendicular by perturbing the null axis toward a positive one. If that column vanishes there are no valid old removals. Reflection handles addition.

## Limits

CHECKED · A sum of unrelated one-positive matrices need not pass the test. The neighboring columns and positive interior $u_k$ supply the cancellation. No claim for an arbitrary sparse starting slice or noncomplementary sum.

## Tried on

- Yang–Mills (2026-12-22), CHECKED · Direct repeated positive insertions fail. For two nonproportional real functions of one Haar link the matrix of integrated products is a strictly positive definite Gram matrix. It already has two positive eigenvalues. ARGUED · Try only after changing the variables or enforcing an occupancy constraint. See the [local test](../work/openai/b14/wilson-tests.md) for the stronger failure on a zero-diagonal display.
- Log concavity of constrained lattice counts, ARGUED · Look for an encoding by complementary coordinates whose factors satisfy the initial two-step tests.
