---
name: A single contraction detecting many rectangular witnesses
does: Combine a finite list of maps between two hereditary supports into one map with norm one wherever any input crosses threshold.
use_when: Different representations may see different rectangular maps and summing them risks cancellation.
kind: algebraic
field: Operator algebras
status: proved
checked: CHECKED by Codex by cutting twice, checking the order inequalities and verifying the norm-one conclusion in each image.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/paper.pdf — §7, transfer between two supports, with the cuts lemma of §2 (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/build/sections/shrinking.tex#L41-L103)
found: 2026-12-26
---

## Statement

PROVED. Assume $A$ is a $C^*$-algebra whose Cuntz semigroup satisfies $(k+1)x\le ky\Rightarrow x\le y$, and for every $x$ and integer $k\ge1$ there is $u$ with $ku\le x\le(k+1)u$. Here $[x]\le[y]$ means $x$ is a norm limit of compressions of $y$ after stabilization, and sums are by direct sum.

Let $B\subseteq A$ be hereditary, $l,m\ge1$, $D\in M_l(B)_+$, $E\in B_+$, and $w_i\in M_{l,1}(B)$ satisfy $w_iw_i^*\in\operatorname{her}(D)$ and $w_i^*w_i\in\operatorname{her}(E)$, $1\le i\le m$. Write $\operatorname{her}(D)=\overline{D M_l(B) D}$ and likewise for $E$. For every $\delta>0$ there is a contraction $v$ of the same shape satisfying both hereditary conditions and, in every representation $\sigma$ of $B$,
$$
 \max_i\|\sigma(w_i)\|\ge\delta\ \Longrightarrow\ \|\sigma(v)\|=1.
$$

## Why it works

For $T=\bigoplus_i w_i^*w_i$ we have $[T]\le m[E],m[D]$ using equality of the two support classes of each map. Divide at $m+1$ to choose $(m+1)[r]\le[T]\le(m+2)[r]$. The first order property now gives $[r]\le[E],[D]$. Choose $\eta>0$ with $[(T-\delta^2/2)_+]\le(m+2)[(r-2\eta)_+]$ by compact containment. The comparison lets one realize a cut of $r$ inside the hereditary algebra of $E$.

Use polar isometries $u_E,u_D$ to place the hereditary algebra of $(r-\eta)_+$ on both sides, with its support as common initial projection. This uses the cut placement lemma, applied after moving to the stabilization of $B$ if needed. For $0\le j\le1$ continuous, zero up to $\eta$ and one from $2\eta$ on, set $v=u_D j(r)u_E^*$. Factoring through two square roots of $j(r)$ gives membership in the prescribed rectangular space. CHECKED a threshold crossing leaves the cut of $T$ nonzero in the representation. The smaller spectral piece $(r-2\eta)_+$ therefore survives in its $E$ copy. On that nonzero support $v^*v$ is the identity.

## Limits

For placements in the ambient stabilization, first replace $(r-2\eta)_+$ in the comparison by its equivalent $E$ copy. The resulting comparison of two elements over $B$ holds inside the stabilized hereditary subalgebra by §2, so any representation of $B$ sees it. The resulting map detects visibility. It need not interpolate any $w_i$ or retain quantitative mass. The comparison on the left and both placements must use the same class. The subsequent uniform [shrinking lemma](two-support-shrink.md) needs a further argument.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. A minimal vacuum projection prevents the full divisibility hypothesis in finite matrix models. Even perfect norm detection in every visible sector cannot sum the thermal weights.
