---
name: Matching-flow shares from log-concavity defects
does: Bound a coordinate edge of an exactly balanced product flow on both sides by discrete log curvature.
use_when: Approximate columns overwhelm a small expansion gain, while exact matching alone permits tiny weights.
kind: comparison
field: Graded posets
status: proved
checked: CHECKED the defect multiplicities and normalization by hand.
source: https://arxiv.org/pdf/2612.37176v2 §4, Thm. 4.1 and Lemmas 4.2–4.3, pp. 15–22
found: 2026-12-28
---

## Statement

PROVED. Suppose a finite graded poset with log-concave layer sizes $p_i$ and no internal empty layers has a flow on covers with row sums one and column sums $p_i/p_{i+1}$ between consecutive layers. Adjoin a chain $0,\ldots,t-1$, $t\ge3$. At old rank $i$, new coordinate $j$, set $b=t-1-j$, $S_-=\sum_{\ell=i-b+1}^{i}p_\ell$, $S_+=\sum_{\ell=i+1}^{i+j+1}p_\ell$ (outside ranks zero). The share for raising the new coordinate, away from the final total rank, is
$$s=\frac{S_-(p_i-p_{i+j+1})+S_+(p_i-p_{i-b})}{p_i(S_-+S_+)}.$$
Send the rest through the old flow. This preserves normalized matching (CITED share formula). If $p$ is positive on $[i-b,i+j+1]$, let $\theta=\max p/\min p$ there and $\kappa_-,\kappa_+$ be the minimum and maximum of $\ln(p_m^2/(p_{m-1}p_{m+1}))$ in its interior. For $w=(j+1)b$,
$$w\kappa_- e^{-w\kappa_+}/(2\theta)\le s\le w\kappa_+\theta/2.$$

PROVED. Starting with a chain and averaging the recursively built flow over all coordinate orders, on the $n$-fold product for $n\ge20004$, $M=(t-1)n/2$, $M-t\le k<M$, each edge from rank $k$ has weight between $0.18/(tn)$ and $(10^4+1+2.8\ln n)/n$.

## Why it works

CHECKED. Expand the numerator into equal-index-sum differences of products. Each is $p_i p_l(1-e^{-D})$ where $D$ sums log defects over a rectangle by telescoping first differences. The rectangle areas total $(j+1)b(b-1)/2+b(j+1)(j+2)/2=wt/2$, each at most $w$. Use $De^{-D}\le1-e^{-D}\le D$ and compare $p_l$ to the mean of the $t$ denominator terms. The paper controls typical prefixes of a random order by concentration and a moderate-deviation estimate.

## Limits

The lower bound degenerates on flat windows. I checked the local argument. Some constants for random prefixes remain unchecked. The flow averaged over orders need not be efficient to evaluate directly.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen without a positive ranked expansion with controlled adjacent multiplicities.
- Generalized Dedekind problem (2026-12-28) — ARGUED. Test whether the averaged central edge bound can lose its logarithm. To disprove that route, seek a sequence of rank-constrained endpoints where $n$ times the averaged edge weight diverges. CITED §9.1, p. 42 leaves this open.
