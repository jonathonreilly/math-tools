---
name: Complementary flattening ranks by determinant reflection
does: Decompose two crossing identity tensors into integer slices with complementary rank budgets across two other cuts.
use_when: Both cuts have full rank and separate low-rank decompositions would give incompatible summands.
kind: algebraic
field: Tensor geometry
status: proved
checked: Codex checked geometric-series orthogonality, degree accounting, reflection factors and rank count on paper.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 22–25, Lemma B.1 and Propositions B.2–B.3
found: 2026-12-22
---

## Statement

**PROVED.** A symbol $(I,J)$ is a pair of finite subsets of the nonnegative integers of equal cardinality $n$. Its energy $e$ sums $2i+1$ over both sets with multiplicity. Let $P(N)$ count all symbols of energy at most $N$. Choose two nonempty classes $\Sigma_i$ with fixed $(n_i,e_i)$, and let $a,c\in\Sigma_1$, $b,d\in\Sigma_2$. Put $H=2(e_1+e_2)$. There are integer arrays $T_N$ for $0\le N\le H$ with
\[
 [a=c][b=d]=\sum_{N=0}^H T_N,\qquad
 \operatorname{rank}_{ad|bc}T_N\le(N+1)P(N),\quad
 \operatorname{rank}_{ab|cd}T_N\le(H-N+1)P(H-N).
\]
Both factorizations are sums of integer outer products, so work over every field. $\log P(N)=(\kappa+o(1))\sqrt N$ with the same positive constant in both bounds.

## Why it works

**CHECKED** construction. Set $y=X^2$ and let $B(i,j),C(i,j)$ be the $t^j$ coefficients of $(1+t)^i/(1+yt)^{i+1}$ and $(1+yt)^i/(1+t)^{i+1}$ respectively. In the order $a,d,c,b$, use rows from the $I$ sets and columns from the $J$ sets, each increasing. Specify upper blocks by the following entries at row $i$, column $j$, with $h_i=X^{2i+1}$.
\[
 M_{ad}=C(i,j),\quad M_{ac}=[i=j]h_i,\quad M_{ab}=(y-1)h_i B(i,j),
\]
\[
 M_{dc}=h_j B(j,i),\quad M_{db}=-[i=j]h_i,\quad M_{cb}=-(y-1)C(i,j).
\]
Use zero diagonal blocks and opposite transposed **formulas** below the diagonal, evaluated on the actual row and column sets. At $X=1$ the two off-diagonal pair blocks are triangular, the second diagonal pair block is zero. Thus $\det M$ tests crossed equality up to a fixed sign and swapping $I,J$ at $c,d$. Apply those relabelings and normalize the nonzero sign at one matching input. Take the $X^N$ coefficient.

For the first cut the key identity is
\[
 (1-y)\sum_{r<R}y^r B(r,i)B(r,j)=[i=j]y^i\bmod y^R.
\]
Sum the product of the two generating functions as a geometric series. Its denominator simplifies because $(1+yt)(1+ys)-y(1+t)(1+s)=(1-y)(1-yts)$. With $R=N+1$ the off-diagonal blocks factor modulo $X^{2R}$ through $\operatorname{diag}(h_r)_{r<R}$ using delta rows and $B$ rows, with factor $y-1$ on the $b$ side. Expand the determinant through these two factorizations by minors. The two selected index sets must have equal size since each side is square. They cost their energy in degree, leaving at most $N+1$ coefficient splits between the sides.

Finally $C(i,j)=y^jB(i,j)|_{y\mapsto1/y}$. Under $X\mapsto1/X$ scale rows and columns of $a,c$ by $h_i$, of $d$ by $(y-1)y^i$, of $b$ by $y^{i+1}$. Exchanging $b,d$ then restores the formulas up to $(1-y)$ on the new $d$ rows and columns. These factors cancel in the determinant, leaving reciprocal degree $H$. This proves the other cut. The count growth follows by interleaving $k$ symbols using residues $r,k-1-r$ on the two sets, giving $P(k^2N)\ge P(N)^k$. The product $\prod_{i\ge0}(1+t^{2i+1})^2$ at $t=e^{-1/\sqrt N}$ bounds $\log P(N)=O(\sqrt N)$. Approximate the supremum of $\log P(N)/\sqrt N$ by one fixed $N$ and interleave.

## Limits

The rank bounds apply to the **same** coefficient for both cuts. They do not control coefficient norms, positivity or cancellation after evaluation. The later metric conclusions need additional spectral machinery.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct use seen.** A recoupling estimate for intersecting representation lines would need uniform control of the signed norm sum. Rank alone does not give it.
- **Matrix multiplication exponent (2026-12-22) — ARGUED, untested.** Test whether two competing flattenings of a candidate degeneration admit one reciprocal polynomial with similarly complementary costs.
