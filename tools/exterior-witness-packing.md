---
name: Packing by witnesses outside their cells
does: Bound total marked volume when each marked cube has a nearby region with few finer marks.
use_when: Good points can move across cell boundaries and pointwise ancestry no longer controls overlap.
kind: local-to-global
field: Nodal geometry
status: proved
checked: Codex checked both mismatch directions and derived a dimension-dependent bound for cubes, including dimension four.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-nodal-length-on-smooth-surfaces-September-23-2026/paper.pdf §5, packing from nearby witnesses
found: 2026-12-22
---

## Statement

**PROVED** for squares. **CHECKED** for dimension $d\ge1$ as follows. Take a finite family $\mathcal F$ in the $A$-adic subdivision tree of $Q_0\subset\mathbb R^d$, integer $A\ge2$. Let $D\ge1,\delta>0,J\ge0$ with $J$ integral. For each $Q$ require a measurable $Y_Q$ in the concentric dilate $DQ$ with volume $\ge\delta |Q|$. Almost every $y\in Y_Q$ belongs to at most $J$ members of $\mathcal F$ strictly smaller in side than $Q$. Set
\[
 \alpha=\delta/(2D+1)^d,\quad
 B=\frac{4d(D+1)D^d(1+2(D+1)/A)^{d-1}}{A-1},\quad
 M=\max(1,\lceil2B/\alpha\rceil).
\]
Then
\[
 \sum_{\mathcal F}|Q|\le 2D^d(2(M+J+1)+1)|Q_0|/\alpha .
\]

## Why it works

**CHECKED.** Rank by one plus the number of marked ancestors. At a fixed rank greedily keep disjoint $D$-dilates largest first. Each discarded cube lies in a $(2D+1)$-dilate of a kept cube. Since the undilated rank is disjoint, selected witnesses have summed volume at least $\alpha\sum|Q|$.

Count at $y\in Y_Q$ every larger mark $F$ where membership of $y$ disagrees with containment of $Q$. For side $t=A^{-\ell}s(F)$ a mismatching $Q$ lies entirely within sup-distance $(D+1)t$ of $\partial F$, on either side. The collar is covered by $2d$ slabs of thickness $2(D+1)t$ and other sides $s(F)+2(D+1)t$. All side-$t$ cubes are disjoint and $|Y_Q|\le D^d|Q|$. Summing $\ell\ge1$ bounds the integrated mismatch by $B\sum|F|$.

Discard points with more than $M$ mismatches, losing at most half the guaranteed total. At a retained point the rank differs from the number of all containing marks by at most $M+J+1$. At most one witness contributes per rank, and all lie in $DQ_0$. Integrate.

## Limits

**ARGUED.** The proof spends a boundary layer at every finer scale. Singular measures supported on faces need a replacement for that estimate. The constant deteriorates with $D$ and $\delta^{-1}$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing.** Mark first entries into bad block regimes in a four-dimensional subdivision. The estimate permits a nearby regular collar to witness each entry even when it lies across the block boundary. Check a persistent winding sheet first. If every positive-volume neighboring region sees unboundedly many finer entries, the premise fails. A block cost must also scale as physical volume, since this lemma alone does not pay one unit per microscopic block.
