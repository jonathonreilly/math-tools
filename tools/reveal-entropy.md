---
name: Summed conditional dependence along a random reveal
does: Bound the accumulated error of replacing small conditional marginals by products under a global entropy budget.
use_when: Many reveal depths enter the proof and choosing one good depth is insufficient.
kind: concentration
field: Entropy and probability
status: proved
checked: CHECKED by Codex via random permutation increments with a factor-two improvement
source: https://arxiv.org/pdf/2612.41399 · §5, (5.4)–(5.8) and (5.14)–(5.17), pp. 17–19, 22–23
found: 2026-12-26
---

## Statement

**PROVED** with twice the constant in (5.7). **CHECKED** sharper form. Let $\nu$ be a law on $N$ copies of a standard Borel probability space with reference $\mu$, $H=D_{\rm KL}(\nu\|\mu^{\otimes N})<\infty$. Reveal coordinates in independent uniformly random order. Given the first $j$ indices and values and the next $k$ distinct indices, take the relative entropy of the conditional joint law of those $k$ values against the product of their individual conditional marginals. Denote its expectation by $d_{j,k}$. For $2\le k\le M\le N$,
$$\sum_{j=0}^{N-M-1} d_{j,k}\le\frac{k(k-1)H}{2(M-k+2)}.$$
No exchangeability is assumed.

## Why it works

Let $h_j$ be the expected relative entropy to $\mu$ of the next coordinate given the revealed data and its index. Chain rule gives $\sum_{j<N} h_j=H$, $h_{j+1}-h_j=d_{j,2}\ge0$, and
$$d_{j,k}=\sum_{a=1}^{k-1}(h_{j+a}-h_j)
=\sum_{b=0}^{k-2}(k-1-b)(h_{j+b+1}-h_{j+b}).$$
**CHECKED.** For fixed $b$ the inner sum over $j$ telescopes to $h_{N-M+b}-h_b\le H/(M-b)$ by monotonicity. Sum the triangular weights instead of replacing each by $k$. By Pinsker and Cauchy–Schwarz the sum of expected errors on tests bounded by one is at most $\sqrt{2(N-M)\sum_jd_{j,k}}$. For replacement sampling separately charge collisions at most $k(k-1)/(N-j)$ per stage for the residual labels.

## Limits

Distinct indices are uniform, not neighbors chosen by a graph. Conditioning on a rare value has no pointwise guarantee. The paper also estimates centered forces, which requires extra product comparison. I did not check every such estimate.

## Tried on

- **CHECKED · Yang–Mills (2026-12-26), naive local use fails.** Pair $2m$ bits into $m$ independent pairs of equal fair bits. Initially a uniformly chosen distinct ordered pair has mean mutual information $\log2/(2m-1)$, a designated partner has $\log2$. Thus a vanishing average does not control even one prescribed local coupling. Try this only after proving actual spatial averaging of the force.
