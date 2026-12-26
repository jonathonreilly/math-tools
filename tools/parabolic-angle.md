---
name: Inverse Gram bound for two parabolic averages
does: Find the sharp nonconstant correlation between two fundamental weight orbits and identify its equality space.
use_when: Two large fixed spaces omit one generator each and pairwise projection angles form a positive definite comparison matrix.
kind: decay-and-gaps
field: Weyl groups and algebraic geometry
status: proved
checked: CHECKED by Codex for the inverse-matrix comparison and attainment. Full equality classification read but not independently proved.
source: https://arxiv.org/pdf/2612.40929v1 §5 Theorem 5.1, pp. 16–17
found: 2026-12-26
---

## Statement

PROVED. Let $W$ be an irreducible finite Weyl group of rank $l\ge2$ on its real reflection space $V$, $C$ the Gram matrix of unit simple roots, $L=C^{-1}$, $b_i$ unit fundamental weight directions. For uniform $w\in W$ consider $Q_{ji}f(wb_j)=E[f(wb_i)\mid wb_j]$ for $i\ne j$. On real mean-zero $L^2$ with uniform orbit measures its norm is
\[
 x_{ij}=L_{ij}/\sqrt{L_{ii}L_{jj}}.
\]
The maximizing subspace consists of the functions $z\mapsto(v,z)$ on $Wb_i$, sent to $z\mapsto x_{ij}(v,z)$ on $Wb_j$.

CHECKED comparison version. Take orthogonal projections $P_a$ on a finite-dimensional real Hilbert space with zero common kernel. Suppose on the complement of each pair's common image the two images have angle cosine at most $c_{ab}=c_{ba}\ge0$. If $C$ with diagonal one and entries $-c_{ab}$ off diagonal is positive definite, the same expression bounds $\|\Pi_j\Pi_i\|$ from above, where $\Pi_i$ projects onto $\bigcap_{a\ne i}\ker P_a$.

## Why it works

CHECKED. For $f=\Pi_i f$, $f'=\Pi_j f$, solve $\sum_{a\ne j}P_ag=f-f'$ on the orthogonal complement of the kernel. Put $d_a=\|P_ag\|$ and $D=\|P_if\|$. Pair with each $P_ag$. The common image contributes a nonnegative square and the remaining cross term is at least $-c_{ab}d_ad_b$. Divide positive rows by $d_a$, keeping the trivial inequality for zero rows. Thus $C_{\hat j,\hat j}d\le D e_i$. Its inverse is entrywise nonnegative by the geometric series for $I-C_{\hat j,\hat j}$ (symmetric nonnegative with spectral radius below one). Since $P_j f'$ is orthogonal to each common image with $P_a$ for $a\ne j$, pairing with $-P_jf'$ gives $\|P_jf'\|\le\sum c_{ja}d_a\le D L_{ji}/L_{jj}$ by block inversion. Reverse on an eigenvector of $\Pi_i\Pi_j\Pi_i$ to get the squared bound.

For simple reflections $s_a$, $P_a=(I-s_a)/2$. The two-generator rotation gives $c_{ab}=\cos(\pi/\mathrm{ord}(s_as_b))$. Averaging $b_i$ over the stabilizer of $b_j$ projects onto its line, giving attainment. The paper propagates equality in the comparison along the diagram to recover the entire reflection copy.

## Limits

The general comparison gives only an upper bound. Remove joint invariants and measure angles in the actual inner product. The estimate degenerates close to singularity of $C$. The paper's classification of the ambient manifolds is not needed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, worth testing on gauge-invariant conditional expectations for thick overlapping Wilson slabs. Let $P_a$ be the complementary redraw projections. Estimate angles after removing intersections in the tilted measure. On a long path with common neighbor cosine $c$, the smallest comparison eigenvalue is $1-2c\cos(\pi/(m+1))$ for $m$ sites by the sine eigenvectors. A uniform $c>1/2$ kills that design. Even success needs a transfer and multiplicity argument and an SU(2)-specific source of small angles.
