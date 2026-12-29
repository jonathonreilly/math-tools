---
name: Alternating line quotients in symmetric powers
does: Prove global generation by charging a negative twist only once per filtration factor.
use_when: A rank-two bundle has two line quotients with badly twisted kernels whose product has good degree.
kind: bound
field: Algebraic geometry
status: proved
checked: Codex checked the two-step filtration including coincident kernel lines and the worst bidegree.
source: https://github.com/openai/math/blob/25d68c071b/preprints/ample-rank-two-bundles-on-the-quadric-surface-without-griffiths-positive-metrics-September-24-2026/paper.pdf §§2–3
found: 2026-12-26
---

## Statement

**PROVED.** Suppose a rank-two bundle $V$ on a projective variety has exact sequences $0\to K_i\to V\to L_{3-i}\to0$ of bundles with line ends for $i=1,2$. Set $K=K_1K_2$ (tensor products). For even $n\ge2$, $\operatorname{Sym}^n V$ has a filtration with line factors
\[
 K^j L_2^{n-2j},\quad K^j K_1 L_1^{n-2j-1}\quad (0\le j<n/2),
 \qquad K^{n/2}.
\]
If after twisting each by $P^{n-1}$ they are globally generated and have zero $H^1$, and $P$ is very ample, then $\mathcal O_{\mathbb P(V\otimes P)}(n)$ is very ample in the quotient convention.

## Why it works

**CHECKED.** Split the first exact sequence locally. The monomials with at least one kernel factor give the kernel $K_1\operatorname{Sym}^{r-1}V$ of the map onto $L_2^r$. Now apply the *other* sequence inside this kernel, leaving $K\operatorname{Sym}^{r-2}V$. This never requires two independent lines in one fibre. Vanishing lifts generators from successive quotients. The resulting generated bundle embeds its quotient projectivization into a product with the base. Veronese on fibres and Segre with $P$ on the base supply the missing twist.

**PROVED — Example.** On $\mathbb P^1\times\mathbb P^1$ let $P=\mathcal O(1,1)$, $L_1=\mathcal O(24m,0)$, $L_2=\mathcal O(0,24m)$ and $K_i=L_i(-3m,-3m)$ for integer $m>0$. Then $K=\mathcal O(18m,18m)$. The worst single entry before twisting is $-3m$, attained at $j=0$ in the second family. Thus even $n\ge3m+1$ suffices by generation and Künneth.

## Limits

**CITED.** The embedding and line cohomology facts are standard. I checked no optimality. A quotient generically of rank one with a base locus need not give the required locally split sequence. This certificate does not construct a positive curvature metric.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. The two exact sequences and cohomological lifting have no identified counterparts for the Wilson transfer operator.
