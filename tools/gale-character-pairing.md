---
name: A perfect Gale tensor from one evaluation plane
does: Replace a character summand of a coordinate-root cover by a Fermat line paired with a complementary cover of smaller dimension in low codimension.
use_when: The phase action is diagonal and every maximal coordinate minor of the defining plane is nonzero.
kind: algebraic
field: Diagonal complete intersections
status: proved
checked: CHECKED by Codex on complementary dimensions, product maps, signs, rank transport and the graph degree.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026/paper.pdf §§5.1, 6 and 6.1, with applications in §§7–8
found: 2026-12-26
---

## Statement

PROVED. Let $n\ge2$, $m\ge2$, $0\le d\le m-2$, and let $P\subset\mathbb C^m$ have dimension $d+1$ with all maximal coordinate minors nonzero. Define $X_P=\{[x]:(x_i^n)\in P\}$ and $Q=P^\perp$ for the **bilinear** dot product. Put $N=m-2$, $d'=N-d$, and $F_n^N=\{\sum z_i^n=0\}\subset\mathbb P^{m-1}$. Characters of $\mu_n^m/\mu_n$ are exponent vectors $b$ modulo $n$ with zero sum. Use pullback eigenspaces over $\overline{\mathbb Q}$.

For nonzero $b$ with support $S$ of size $s$, its cohomology on $X_P$ occurs only in degree $d$ and has rank $\binom{s-2}d$, zero if $s<d+2$. For full support, the morphism
\[
 f:X_P\times X_Q\to F_n^N,\qquad [z_i]=[x_i y_i]
\]
pulls any generator of the one-dimensional $b$-part in degree $N$ to a perfect tensor, giving $H^d(X_P)_b^*\simeq H^{d'}(X_Q)_b$ on underlying spaces.

For general contributing $S$, let $P_S=\operatorname{pr}_S P$, $Y=X_{P_S^\perp}$ and $h=s-d-2$. On $X_{P_S}\times Y$ take $f$ for $P_S$. The operation
\[
 (\alpha,\beta)\longmapsto p_S^*\,(\operatorname{pr}_{X_{P_S}})_*
 (f^*\alpha\smile \operatorname{pr}_Y^*\beta)
\]
uses coordinate forgetting $p_S:X_P\to X_{P_S}$. It maps the Fermat $b|_S$ line times $H^h(Y)_{-b|_S}$ onto the desired summand. The rational graph map acts on all of $H^{d+2h}(F_n^{s-2}\times Y)(h)$.

## Why it works

PROVED. At distinct $a_i$ use planes $P_j$ of evaluations of degree $\le j$ polynomials. The curve $C=X_{P_1}$ has character dimension $s-2$ in degree one by the punctured-sphere Euler characteristic. Multiplication $C^j\to X_{P_j}$ is the quotient by permutation and phase tuples of total product one, by factorization of binary forms and normality. Odd cohomological degree converts permutation invariants into exterior powers. Put $c_i=1/\prod_{l\ne i}(a_i-a_l)$. Interpolation gives $\sum_i c_i a_i^k=0$ through $k=N$. Thus $P_d^\perp=\operatorname{diag}(c_i)P_{d'}$, and a choice of $n$th roots implements the identification on covers.

CHECKED. Multiplying in two stages gives exactly the same coordinates as multiplying all $N$ factors. The top wedge therefore splits into the signed sum of $v_I\otimes v_{I^c}$, one nonzero per row and column with unnormalized alternation. The map exists everywhere since at most $d+d'=m-2$ coordinates can vanish. In flat frames its cohomology pullback is constant on a connected smooth family, so the rank holds at every plane. For a zero-dimensional endpoint evaluation at one root point is diagonal scaling. Forgetting coordinates divides out their phase group. Integration against the opposite character costs $2h$ degrees by duality.

## Limits

A full-rank matrix varying only algebraically could drop rank. Flatness is essential. In codimension two the dual sources are one curve or points, always with the Fermat factor. The paper requires very general parameters for the further curve argument. I did not check the full marked-family comparison or the Hodge locus theorem.

## Tried on

- Hodge conjecture for higher-codimension diagonal intersections (2026-12-26). ARGUED try codimension three, where full support leaves a surface. Check first whether its products with the remaining sources are covered by a Hodge theorem.
- Yang–Mills (2026-12-26). ARGUED no direct use of flat rank. Even a fixed identity between two lines has norm tending to zero if the target norm shrinks. CHECKED a related idea in [line-holonomy](line-holonomy.md). For independent Haar products the cyclic trace pairs two orthogonal lists by a permutation. This time the metric is known. The pairing yields both a quantitative contraction and a lower bound on approximation rank. The argument stops when the endpoint weights can read both lists.
