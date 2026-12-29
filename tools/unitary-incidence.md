---
name: Allocating simultaneous unitary fixed spaces by nested minors
does: Forces fixed planes for several coupled block products with arbitrary unitary coefficients.
use_when: The same matrix appears repeatedly with both signs and the signed count matrix has full row rank.
kind: algebraic
field: Topological group theory
status: proved
checked: Codex checked the pivot sizes, tangent isomorphism and top exterior coefficient by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nonsingular-systems-of-equations-over-arbitrary-groups-October-5-2026/nonsingular-systems-over-arbitrary-groups.pdf §2, simultaneous fixed spaces and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Theorem-for-Groups-September-24-2026/The-Kervaire-Theorem-for-Groups-September-24-2026.pdf §3, Lemma 3.1, degree modulo two
found: 2026-12-28
---

## Statement

**PROVED.** Let $k_1\ge\cdots\ge k_r>0$ be integers. Each of $n$ ordered lists contains pairs $(i,s)$ with $1\le i\le r$, $s=\pm1$, repetitions allowed. Set $d_j$ to the sum of the block sizes $k_i$ in list $j$ and $b_{ij}$ to the sum of signs there for $i$. Suppose $B=(b_{ij})$ has row rank $r$ over $\mathbb Q$. For arbitrary $P_j\in U(d_j)$ one can choose $X_i\in U(k_i)$ simultaneously so that
\[
 F_j=\operatorname{diag}_{(i,s)\text{ in list }j}(X_i^s)P_j
\]
fixes at least $k_t$ dimensions for each $j=j_t$, where columns $j_1,\dots,j_r$ are any distinct choices with all first-$t$ nested minors nonzero. Such columns exist by extending the previous independent columns on the first $t$ rows. Empty lists impose no constraint. In particular total nullity of $F_j-I$ is at least $\sum k_i$.

## Why it works

**CHECKED.** Assign $l_{j_t}=k_t$, otherwise zero. Each selected column contains a block from the first $t$ rows, so $l_j\le d_j$. Record a fixed plane as part of the incidence space $(W,E)$, $W\in U(d)$ fixing $E\in\operatorname{Gr}_l(\mathbb C^d)$ pointwise. The bundle has fiber $U(d-l)$ and dimension $d^2-l^2$. Its projected fundamental cycle has dual class of degree $l^2$. Intersect with $X\mapsto X\oplus(-I)$ on $U(l)$. The unique intersection is transverse because the two diagonal tangent blocks come from $X$ and the fiber and varying the plane gives twice every off-diagonal skew direction.

**PROVED.** For one variable with signed sum $\pm1$, homotope $P$ to identity and rotate each inverse pair to cancel. Move the unused identity blocks to $-I$. The above intersection has odd degree, enough by CITED mod-two degree theory. For arbitrary rank use compatible primitive rational cohomology generators $e_a$ of $U(d)$ of degree $2a-1$ (CITED exterior cohomology, compatibility derived via the last-column bundle). The incidence class has leading term $c e_1\cdots e_l$ with $c\ne0$ by that intersection. All other terms are shorter since $u$ distinct generators cost degree at least $u^2$.

Pullback of $e_a$ in column $j$ is $\sum_{i:k_i\ge a} b_{ij} e_a^{(i)}$ by primitivity and inversion. Since $\sum l_j^2=\sum k_i^2$ and $\sum l_j=\sum k_i$, only leading terms can supply every generator. Group by $a$. The top coefficient is, up to sign and nonzero constants, the product over $a=1,\ldots,k_1$ of the nested minors of size $\#\{i:k_i\ge a\}$. Nonzero intersection gives simultaneous fixed spaces.

## Limits

No continuous selection or measure bound. Nonzero even minors make parity alone inconclusive. Without rank, one list of a scalar $X$ and its inverse with $P$ swapping the two coordinates times $i$ always has eigenvalues $\pm i$. I did not independently reconstruct the cohomology theory.

## Tried on

- **CHECKED · Yang–Mills (2026-12-28), failed as a direct SU(2) choice.** Even for a single positive size-two block, fixing both directions forces $X=P^{-1}$. This can violate determinant one. Existence of an auxiliary unitary gives no Haar-weighted lower bound.
- **PROVED · Howie’s nonsingular systems (2026-12-28), applied in §4.** One matrix per disk type must work at every occurrence. Applying the one-matrix result separately would lose that compatibility.
