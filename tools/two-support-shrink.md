---
name: Shrinking two supports without losing representation coverage
does: Reduce one cross-compression by a universal factor while preserving the union of detectable representations.
use_when: One may shrink either of two hereditary pieces but cannot discard a representation where one was large.
kind: algebraic
field: C*-algebras
status: proved
checked: CHECKED by Codex only the compression inequality and the final spectral contradiction, not the full intervening construction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/paper.pdf — §7, two-support shrinking, steps 1–8 (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/build/sections/shrinking.tex#L17-L565)
found: 2026-12-26
---

## Statement

PROVED in the manuscript. Let $A$ be a C*-algebra whose Cuntz semigroup satisfies both $(m+1)x\le my\Rightarrow x\le y$ and $\forall x\,\exists u,\ m u\le x\le(m+1)u$ for every integer $m\ge1$. Here classes are positive elements of the stabilization modulo mutual norm approximation by compressions, added by block sum. Let $a,b$ be positive contractions, $p_a,p_b$ their support projections in the bidual, $z$ in the unitization with $\|p_a z p_b\|\le1$. There is a numerical $0<c<1$ independent of the data and positive contractions $a'\in\overline{aAa}$, $b'\in\overline{bAb}$ with
$$
 \|p_{a'} z p_{b'}\|\le c,\qquad
 \max(\|\pi(a)\|,\|\pi(b)\|)\ge1/2
 \Rightarrow (\pi(a'),\pi(b'))\ne(0,0)
$$
for every irreducible representation $\pi$.

## Why it works

In a seven-fold corner put $L=UPU^*$ for an isometric column with block lengths $1,2,3,1$, first entry $1/2$ and adjustable middle columns. Set $t=1/2$, $Q=\min(1,2b)$, $a'=(L-t)_+$ and $b'=Q[Q(c^2t-z^*Lz)Q]_+Q$. CHECKED on the closure of the range of $Q[Q(c^2t-z^*Lz)Q]_+^{1/2}$ the form $z^*Lz$ is at most $c^2t$. This follows by sandwiching the inner self-adjoint operator with the square root of its positive part. Use $L\ge t p_{a'}$.

The [common witness](common-support-witness.md) combines rectangular witnesses without losing detectable representations. The difficult part is retaining visibility through the two cuts. If both cuts vanish as $c\uparrow1$, saturation forces the compressed $zQ$ into the isometry range and its first row recovers the input. A column selected by testing longer and longer words forces a nonzero defect projection in the limit. The second column puts mass in this projection. CHECKED the final contradiction in step 8. The mass forces $\|yy^*\|\ge3/64>0.015$ and therefore a nonzero cut $q$ by the three witnesses. Yet $qy=0$ on a support where $qyy^*q\ge10^{-3}q^2$.

## Limits

The factor is existential. The word tests, column choices and ultraproduct passage are not independently verified here. One retains a union of visibility sets, with no quantitative lower bound on either surviving norm. A nonzero image need not have appreciable trace.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. Finite matrix blocks already fail the divisibility hypothesis on a minimal projection. Representation visibility does not bound lost thermal mass.
