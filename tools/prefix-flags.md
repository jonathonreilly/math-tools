---
name: Energy bounds from shared prefix filtrations
does: Bounds the largest mean pairing of differently split flags by two explicit functions of exposure probabilities.
use_when: Different bases reveal selected increments but agree on every cumulative filtration.
kind: comparison
field: Arithmetic geometry and filtered linear algebra
status: proved
checked: CHECKED by Codex — finite flag proof including the direction of the degree inequality
source: https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/paper.pdf §§6–7, Lemma 6.15 on p. 48 and Proposition 7.3 on p. 52
found: 2026-12-28
---

## Statement

PROVED in the paper for clipped readings with asymptotic errors. CHECKED finite version follows. A weighted flag on a $d$-space over a field is given by the spans of basis vectors of weight at least $t$ for all $t$. Read two flags' weights in any common adapted basis, pairing them by the dot product divided by $d$. Use the resulting root mean square norm.

Take finitely many encodings, each a basis with real score vectors $x_1,\ldots,x_l$ on its $d$ slots. In each encoding the scores are orthonormal for normalized dot product. For every $i$, the flag of $S_i=x_1+\cdots+x_i$ is independent of encoding. Draw an encoding and subset $I$ jointly from any law and let $F$ be the flag of $\sum_{i\in I}x_i$ there. Put $p_i=\Pr(i\in I)$. Let $\hat p$ be the slopes of the least concave majorant of the cumulative sums from $(0,0)$. Then
$$\sum_i\hat p_i^2\ \le\ \sup_{\|G\|\le1}(\mathbb E\langle F,G\rangle)_+^2\ \le\ \sum_i p_i^2.$$

## Why it works

CHECKED. Two flags split together by taking complements in their successive intersections. Their joint multiplicities are determined by the dimensions of those intersections. Let $d_P(U)$ be total induced weight on a subspace $U$. For scores split together it is the minimum total row weight over nonvanishing maximal minors of a basis matrix for $U$ (eliminate lowest weights first). Hence it is superadditive on adding scores.

Set $R=\sum S_i$. Both $R$ and $R+F$ use only nonnegative combinations of common prefixes, because successive differences of membership indicators are at least $-1$. Such sums are intrinsic, by spanning intersections of levels whose weighted thresholds reach the desired level. Return to a fixed encoding and put $Y=\sum p_i x_i$. Superadditivity gives
$$\mathbb E d_F(U)\le d_{R+Y}(U)-d_R(U)\le -d_{-Y}(U).$$
Equality holds at the whole space. Sum over levels of $G$ with their nonnegative weight jumps and include its bottom weight on the whole space. Cauchy–Schwarz yields the upper bound. For the lower bound test the normalized $\sum\hat p_i x_i$, intrinsic by decreasing nonnegative slopes. Each pooled segment preserves its sum, so $p\cdot\hat p=\|\hat p\|_2^2$. The zero case is immediate.

## Limits

Shared dimensions alone do not give shared flags. The arithmetic application also controls clipping, ranks of kernels and transport across primes. Those errors were not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open as a diagnostic. For nested gauge-invariant boundary observables compare exposures in two blocking orders. First check equality of every intermediate filtration after imposing Gauss constraints. Different recoupling bases can violate this even if all dimensions agree. The estimate alone is group blind.
