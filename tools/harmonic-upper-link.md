---
name: Harmonic extension with reversed ties at null components
does: Contract the lower-height upper link of a type by selecting all admissible descending coordinates at once.
use_when: Nested types solve positive definite Dirichlet problems but a union of individually allowed moves can be singular.
kind: local-to-global
field: Coxeter systems and poset topology
status: proved
checked: CHECKED by Codex via a diagonal scaling identity for the Cartan form and an affine triangle test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Harmonic-heights-and-the-Artin-K-pi-1-conjecture-September-23-2026/paper.pdf — §9.1–2, active colors and upper link (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Harmonic-heights-and-the-Artin-K-pi-1-conjecture-September-23-2026/build/sections/global.tex#L9-L317)
found: 2026-12-26
---

## Statement

PROVED, stated for the matrix part of the proof. Let $S$ be finite with one extra frame $o$, $C=2I-B$ with $B$ symmetric nonnegative, zero diagonal, $b_{io}>0$ for all $i\in S$. Join indices when $b_{ij}>0$. Types $U\subseteq S$ are admissible if $C_U$ is positive definite. Fix admissible $T$, finitely many nonnegative vectors $p^k$ on the framed set, levels $k=0,\ldots,m$, harmonic on $T$ (the $T$ rows of $Cp^k$ vanish), $p_o^k=1_{k=0}$. For every admissible $U\supseteq T$, keep all values outside $U$ and solve the harmonic equations inside $U$, obtaining $q^k$.

For $q_i^k=0$ set $s_i^k=0$. Otherwise let $I$ be the component containing $i$ in the graph induced by the positive entries of $q^k$. Use $s_i^k=+1$ if $I$ misses $o$, $k>0$, $(Cq^k)_I=0$, and all higher vectors vanish on $I$ and its neighbors. In all other positive cases set $s_i^k=-1$. Rank $U$ lexicographically from high levels down by
$$
 (\sum_i q_i^k,\ (q_i^k)_i,\ \sum_{i\in U}s_i^k)
$$
in fixed coordinate order. Among admissible strict supersets of $T$, the ones ranked before $T$ form an empty or contractible poset (order complex).

## Why it works

At $T$ use each outside index's highest level incident to a positive entry, including its own position. Select it if its row there is positive or zero with sign $-1$. The harmonic change on $U$ is $-C_U^{-1}(Cp^k)_U$. The inverse is entrywise nonnegative by the Neumann series. At the highest affected incidence, adding only selected indices lowers the rank, and adding none raises it, using the sign sum for zero rows.

Put $K=T\cup\{\text{selected indices}\}$. On a component $G$ of $K$ at its highest incident level the full rows are nonnegative. The restricted vector $v$ is positive by connectedness and $C_Gv\ge0$. CHECKED for $x_i=v_i y_i$,
$$
 x^t C_G x=\sum_i v_i(C_Gv)_i y_i^2+\sum_{i<j}b_{ij}v_iv_j(y_i-y_j)^2 .
$$
Singularity would force $C_Gv=0$, no positive exterior neighbor, and positive level by the frame. Reversed ties then exclude every selected index in $G$, contradicting definiteness on $T$. Thus $K$ is admissible. Intersecting with $K$ retracts the earlier upper part down to a poset with greatest element $K$ when nonempty.

## Limits

For a unit-weight triangle at a positive level with all three values one and frame zero, all three rows vanish. Preferring larger types uniformly would select the entire singular triangle. The lower-link proof separately needs closed sublevels on reversed components. I did not verify the full categorical realization or the lower-link induction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. The contraction concerns topology and supplies no lower eigenvalue bound uniform over growing types. Even a path Cartan matrix has smallest eigenvalue tending to zero.
