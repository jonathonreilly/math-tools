---
name: Square summation through one label in free projection words
does: Control all symmetrized projection products containing a fixed label at one dimension threshold.
use_when: Random phases distinguish multisets but cannot separate their orderings.
kind: bound
field: Free probability
status: proved
checked: Codex checked the complementary subset blocks, missing-label contraction and multiplicity count by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-strong-Kadison-Kastler-stability-September-23-2026/paper.pdf §3, free projection words and sum through one label
found: 2026-12-22
---

## Statement

PROVED. For each $N\ge1$ there is $d_0(N)$ such that for $d\ge d_0(N)$ and $1\le r\le N$, take $r$ unital copies of $M_d$ free for a faithful normal tracial state in a von Neumann algebra. Write $e_a^{(j)}$ for their diagonal minimal projections. For a size-$r$ multiset $W$ from $[d]$, sum $e_{a_r}^{(r)}\cdots e_{a_1}^{(1)}$ over distinct ordered tuples with multiset $W$, obtaining $B_W$. Then
\[
 \|B_W\|\le d^{-(r-1)/2}
 \begin{cases}7\sqrt{(r-1)!}&\text{all distinct},\\ C_r&\text{otherwise},\end{cases}
 \qquad
 \max_a\sum_{W\ni a}\|B_W\|^2\le64 .
\]

## Why it works

Center each projection. Its label synthesis map has Gram matrix $I/d-\mathbf1\mathbf1^*/d^2$. Reduced words act by $p$ annihilations, at most one preservation and $q$ creations. The two outer pieces cost $d^{-(p+q)/2}$. CHECKED. For distinct labels with no preservation the middle matrix splits by complementary subsets into all-ones blocks of norm $\sqrt{p!q!}$. With preservation the remaining label is uniquely missing. Its projections are orthogonal within each row and column, giving norm one before centering, with scalar correction at most $\sqrt{(p+1)(q+1)}/d$. Sum over cuts using $\sum_{p=0}^m\binom mp^{-1/2}\le5$. Scalar substitutions gain extra powers of $d^{-1/2}$ at fixed length.

The distinct contribution through $a$ costs at most $49$ since $\binom{d-1}{r-1}\le d^{r-1}/(r-1)!$. Repeats have at most $r-2$ further labels, hence contribute $O_r(1/d)$. Enlarge $d$ for the finitely many lengths.

## Limits

The order of choices is essential. No bound uniform in unrestricted length at fixed $d$. The large-dimension lifts and subsequent random row reconstruction were not checked.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, failed as a literal fixed-color bound. The needed dimension grows with word length, and color projectors at different sites do not automatically form free copies.
