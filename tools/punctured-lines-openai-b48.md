---
name: Punctured Gram cancellation with degree-preserving line trades
does: Makes full-line matrix sums vanish with a prescribed nonzero total while retaining exact regularity and high incidence girth.
use_when: Removing interpolation nodes spoils the degrees of every surviving point on a deleted line.
kind: construction
field: Finite geometry
status: proved
checked: Codex · Checked interpolation, the slab partition, net degrees, size bounds and the local lemma threshold.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Counterexample-to-Kaplanskys-Direct-Finiteness-Conjecture-in-Characteristic-Two-September-23-2026/paper.pdf §2 Proposition 2.3 and §5, regular affine hypergraph, local trade and slab partition
found: 2026-12-27
---

## Statement

PROVED · Let $Q=\mathbb F_q$, $n\ge1$. If every entry of a polynomial outer product $u v^\top$ over an extension field has degree at most $q-2$, its sum on each full affine $Q$-line and on $Q^n$ is zero. Deleting points with outer products summing to $I_m$ leaves total $-I_m$.

The stronger simultaneous construction uses $q=2^h$ for all sufficiently large $h$. Let $\ell$ be the least prime $-1\bmod q^{100}$, $D=\ell+1$, $b=\lfloor\log_qD\rfloor+20$, $n=10b$, $N=q^n$. For any enumeration $a_0,\ldots,a_{q-1}$ of $Q$ there are holes $O$ among the points $(a_{i_1},\ldots,a_{i_n})$ of index sum at most $(q-2)/2$, with $2N/D^2\le m=|O|\le7N/D^2$. On $V=Q^n\setminus O$ there are distinct full lines of degree exactly $D$ at each point, point-line incidence girth at least 12, and columns $x_v\in Q^m$ with
\[
 \sum_{v\in V}x_vx_v^\top=-I_m,\qquad
 \sum_{v\in f}x_vx_v^\top=0
\]
on each selected line $f$. Also $m<|V|\le m\ell^2$.

## Why it works

CHECKED · Newton products $\prod_j\prod_{u<i_j}(X_j-a_u)$ have triangular evaluation with nonzero diagonal on the index simplex. Interpolate the hole indicators there. Their products have degree at most $q-2$, so all line sums vanish by finite-field power sums. Only the holes remove coordinate outer products. The size bound uses $D^2/2-1\le(D-1)^2$.

PROVED · Start with $D$ line partitions in bundles of $q$. Through a hole in each bundle put the $q$ axes of an affine plane except direction $e$. Replace those axes by the $q-1$ parallels to $e$ missing the hole. Off the omitted axis every point loses and gains one line. On it only the hole changes degree. To force a single distinguished axis in a three-dimensional slab $o+P+\langle d\rangle$, choose a linear $J$ on the plane $P$ without eigenlines over $Q$. Besides the axis take the lines $o+x+\gamma(Jx)d$ with $\gamma(x)=1$, one per nonzero functional $\gamma$. For $x\ne0$, $x,Jx$ is a basis, so each height occurs exactly once.

The paper separates bundle and auxiliary directions by ten-wise independent Vandermonde subspaces. It selects holes excluding duplicate replacements and replacement rectangles. Random planes in separate cosets rule out double-hole slabs and polygons of three to five steps involving ordinary lines. Each bad event uses at most four variables and the paper bounds probability sum per variable by $O(q^{-7})$. Once below $1/16$, local lemma weights twice the probabilities have neighborhood sum at most $1/2$.

## Limits

CITED · Linnik's bound keeps $b$ bounded as $h$ grows. I did not audit every hole-selection or polygon incidence estimate. The trade alone ensures degrees only when no deletions repeat and no insertions coincide or hit holes. Degree $q-1$ already permits a nonzero line sum. Summing regular line constraints is consistent because $D=0$ in $Q$.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED, failed for real positive Gram matrices. Taking traces forces all vectors on each line to vanish. Even and odd parity measures also show that matching every proper marginal need not bound a global defect.
