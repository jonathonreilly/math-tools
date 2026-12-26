---
name: Depth by dyadic aspect-ratio restrictions
does: Recognize when an uncentered convex averaging family is bounded on every Lp above one.
use_when: Eccentricities are unbounded and no single coordinate system makes every set round.
kind: local-to-global
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for the diagonal merge, simplex sandwich and off-sector estimate
source: https://hexagonmath.org/2612.08345v1 · §§1–3, depth definition, one-level test and maximal theorem
found: 2026-12-26
---

## Statement

PROVED. For a nonempty family of bounded open convex sets of positive volume in $\mathbb R^d$ closed under translation and positive scalar dilation let M take the supremum of averages of $|f|$ over members containing x. Form $C(a)=\sup_E|\{M1_E>a\}|/|E|$ over measurable sets of positive finite volume. Sandwich each member between concentric ellipsoids $T_i B$ and $C_0T_iB$ up to translation, B the unit ball, T invertible and $C_0$ uniform. Then $C(a)<\infty$ for one $0<a<1$ is equivalent to uniform finite depth of the ellipsoids. At depth D, $\|M\|_{p\to p}\lesssim (p-1)^{-d(4D+1)}$ for $1<p\le2$ and M is bounded for every $1<p\le\infty$.

Depth at most D means each finite list splits into at most P pieces. Within each piece permit a common invertible left coordinate change and row blocks S with
$cL_{i,S}|w|\le|T_{i,S}^{\,t}w|\le C L_{i,S}|w|$
for all block vectors w, with positive lengths. At depth zero require one block per piece. Otherwise every restriction $2^k\le L_{i,S}/L_{i,J}<2^{k+1}$ on distinct blocks has depth at most D−1 with new choices. P,c,C are uniform through the tree.

## Why it works

CHECKED. Normalize a simplex exceeding half maximal volume to the coordinate simplex. Vertex replacement bounds coordinates by two, giving $C_0=3d(d+1)$ by the inscribed ball. Diagonal ellipsoids have depth at most d−1 by rescaling and merging a pair in one octave. For general blocks, outside pair-comparable frequency sectors the largest $L_{i,S}|\xi_S|$ dominates $|T_i^t\xi|$ from below up to a uniform factor by the reverse triangle inequality. In the other sectors an octave restriction reduces depth. PROVED in the converse, branching is bounded by the indicator test and shearing at each restriction reduces either a rank or the depth on fewer rows.

## Limits

Length comparison alone does not permit merging nearly dependent rows. The constants depend on the entire depth data. I did not check the full shear induction or vector-valued multiplier bounds.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use on an increasing set of link coordinates. Even the explicit exponent grows with dimension.
