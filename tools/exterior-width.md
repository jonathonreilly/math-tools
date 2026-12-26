---
name: Packing conjugate highest weights into exterior powers
does: Cover a simple Hodge summand with as many exterior factors as half its level, irrespective of the number of embeddings.
use_when: Conjugate orthogonal or general linear factors share one active cocharacter and supports cost one per exterior factor.
kind: bound
field: Representation theory and Hodge coniveau
status: proved
checked: CHECKED by Codex on signed columns, dual weights, maximum cost, rational surjectivity and support loss.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §2.6, exterior carriers with endomorphism fields
found: 2026-12-26
---

## Statement

PROVED. Let $V=T_S(1)$ be the Tate-normalized transcendental Hodge structure of a complex projective K3 surface, $G$ its rational Hodge group. Let $H$ be a nontrivial simple rational $G$-module occurring in a finite direct sum of tensor powers of $V$. If every Hodge type $(p,q)$ of $H$ has $|p-q|\le 2b$ for an integer $b\ge0$, there exist $1\le c\le b$ and $1\le k_j\le\dim V$ giving a surjective rational Hodge map
\[
 \bigotimes_{j=1}^c \Lambda^{k_j} V\longrightarrow H .
\]
This step needs no algebraic Kuga–Satake cycle.

## Why it works

CITED Zarhin's description for $E=\operatorname{End}_{HS}(T_S)$. After splitting, the totally real case has standard orthogonal modules indexed by embeddings, and the CM case has pairs $W_\eta\oplus W_\eta^*$ for general linear factors indexed by conjugate pairs. Only one factor sees the nonzero Hodge weights. Apply Galois conjugacy **to the rational target** before bounding each factor. Every width must pass through the active factor. The actual standard spaces are transported, ruling out vector-to-spin triality substitutions.

PROVED. Choose one complex irreducible constituent. At an orthogonal factor take the columns of its integral highest weight, using absolute value of the last coordinate in even dimension and the corresponding sign of the middle wedge. Width is $\lambda_1$. At a general linear factor with decreasing signed entries take width $\max(0,\lambda_1,-\lambda_{\dim W})$. At column $j$ take one wedge on $W$ of height $\#\{i:\lambda_i\ge j\}$ and one on $W^*$ of height $\#\{i:\lambda_i\le-j\}$. Across all factors set $k_j$ to the sum of the heights, padding by zeros. Exterior powers of a direct sum contain these simultaneous choices. The tensor of highest vectors has the required summed weight.

CHECKED. For $(2,1,-2)$ one gets heights $(2,1)$ then $(1,1)$ on standard and dual, yielding $(1,1,-1)+(1,0,-1)$. This uses two columns, including the central character. Taking the maximum width across factors gives $c\le b$. Keep each whole rational exterior power. The shared constituent makes the complex Hom space nonzero, hence its rational form nonzero, and simplicity makes the map onto.

## Limits

The argument needs the full groups and the transitive transport of active embeddings. A bound on adjacent differences would miss determinant powers. I did not reprove the classification. To obtain geometric support in $H^{2d}(S^m)$ one also needs algebraic returns from degree two and algebraicity of the final Hodge map on powers. With these inputs, $c$ returns cost $c$ degrees of codimension, leaving support in codimension $d-c$.

## Tried on

- Generalized Hodge conjecture (2026-12-26). ARGUED for other variations, check first for a factor whose full Galois orbit is invisible to the cocharacter. An uncontrolled such factor kills the count.
- Yang–Mills (2026-12-26). ARGUED no evident use. A highest weight cost counts tensor factors and gives no bound on the energy of a repeated trivial representation.
