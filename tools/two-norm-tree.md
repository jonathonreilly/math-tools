---
name: Truncating a recursion with two different error norms
does: Bound the total output by propagating diffuse error in one norm and counting exceptional charges only above a stopping depth.
use_when: Most contributions contract only in a higher norm and a few large terms have small total mass.
kind: multiscale
field: Banach space theory
status: proved
checked: Codex checked propagation on assigned supports, constants, a bounded-overlap variant and the column estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/paper.pdf §§5.1 and 7.3, parameter choice and estimation of norming expressions, used in §8
found: 2026-12-26
---

## Statement

PROVED (recursion isolated from §7.3). Fix $1<r<\infty$ and a tree through depth d. Each node carries a nonnegative vector $x$ supported on an assigned subset of $[1,L]$. At depth d assume $\|x\|_r\le K$. At each earlier node suppose componentwise
$$
 x\le u+v+\sum_j\sum_{h=1}^{n_j} a_{jh}x_{jh},
 \quad \|u\|_r\le A,\quad \|v\|_1\le B ,
$$
where $u,v$ are nonnegative on the assigned subset, $x_{jh}$ are children with nested assignments disjoint within each j, $0\le a_{jh}\le1/m_j\le1$, and $\sum_j n_j^{1/r}/m_j\le c<1$ at every node. Let $S$ count the nodes above depth d. Then
$$
 \|x_{\rm root}\|_1\le L^{1-1/r}\big(A/(1-c)+c^d K\big)+SB.
$$
An early terminal node can charge its whole vector to u or v.

## Why it works

CHECKED. Substitute u and the depth-d vectors without v first. Recombining children bounded by R in $\ell_r$ costs at most $R\,n_j^{1/r}/m_j$ within group j. Sum across j by the triangle inequality. Every substitution retains the assigned support. Sum the geometric series, then use Hölder **once** at the root. The v contributions each cost at most B since every path coefficient is ≤ 1.

PROVED. The paper assigns block i to a child only when its range meets that one child of the group. If it meets $d_i\ge2$, stop it. Successive ranges imply $\sum_{d_i\ge2}d_i\le2n_j$ since a child has at most one such crossing at either end. For a charge $16d_i^{1/r}/m_j$ this bounds its norm by $32 n_j^{1/r}/m_j$. The [four-hit exclusion](four-window-thinning.md) allows at most eight marked indices per path including first and crop boundaries. Column dual norm ≤ 2 and path coefficients of $\ell_q$ norm ≤ 1 give marked $\ell_q$ norm ≤ $2\cdot8^{1/q}$.

At weight J put $L=L_J$, $\theta=L^{1/r}/m_J$, $b=2\sum_{j<J}L_j$, $1<q<r$, $1/q+1/q'=1$. Stop all weights ≥ J. The bounds are $A=194\theta$, $K=64$, $c<1/8$, $B=16(1+b+L^{1/q'})$, $S\le(1+b)^d$. Choose d with $8^{-d}\le\theta$ and then scale L so $SB\le16L/m_J$, possible since $1/q'<1-1/r$ and $\theta$ stays within a fixed factor at that step. This yields $(2112/7)L/m_J$. Multiplying the block sum by $m_J/L$ gives bounded norm while its prescribed-weight functional evaluates to at least $1/2$. This lets the next weight encode earlier choices.

## Limits

CHECKED. With overlap multiplicity $p_j$ inside group j the pointwise Hölder bound multiplies the group cost by $p_j^{1-1/r}$. If every child hits the same coordinate, the true multiplier can be $n_j/m_j$. A bound on unexpanded children alone does not ensure contraction after substitution. I checked this estimate given the local charges, without certifying every norm-tree input.

## Tried on

- CHECKED · Yang–Mills (2026-12-26) · Conditional application to the [translate test](../work/openai/b32/translation-test.md). Bound the column norms of a Hermitian remainder by the root with $L=N$, $r=2$. If $A+c^dK=o(\sqrt N)$ with c bounded away from 1 and $SB=o(N)$, the trace norm is $o(N)$ by decomposing into single columns. Thus at most $o(N)$ directions can exceed a fixed positive threshold. ARGUED · Open on Wilson data. Check overlap after the first block integration. If all translated columns propagate through each child with no coefficient gain, the contraction hypothesis fails.
