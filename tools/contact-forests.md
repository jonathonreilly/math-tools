---
name: Isolation cancellation and weighted encounter forests
does: Eliminate isolated paths before estimating the norm of a high-order correlation sector.
use_when: Omitting one query makes a centered test vanish and independently resampling that query is exact off contact.
kind: decay-and-gaps
field: Probability and harmonic analysis
status: proved
checked: Derived the cancellation, return graph degree and component factorial, and checked the trace correction for two tags (Codex, by hand)
source: OpenAI 238 [§7, uniform contact cancellation, sparse contact proposition](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf) and OpenAI 238 [§5, sparse stopping](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-four-row-permanent-inequality-and-permutation-moments-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. On $n=2^d\ge2$ points, a sweep visits each coordinate once in any fixed order using independent fair swaps on its pairs. On ordered $1\le k<n$ injections let $K f(x)=E f(\pi x)$, in counting norm. Let $\mathcal H_k$ consist of functions summing to zero in each slot with all other slots fixed. Then

$$
 \|K|_{\mathcal H_k}\|^2\le
 \min\{1,(512e^2dk/n)^{k/2}\},
$$

with zero for $k=1$. The combinatorial input also works separately. If a random $k$-set $O$ of graph vertices satisfies $P(D\subseteq O)\le\prod_{v\in D}p_v$ for all sets, $\sum p_v=k,\ p_v\ge0,\ \max_v\sum_{w\sim v}p_w\le\Delta\le1$, then
$$
 P(G[O]\text{ has no isolates})\le(4e)^k\Delta^{k/2}.
$$

## Why it works

CHECKED. Extend $f$ by zero to all tuples. In $P_A$, slots in $A\subseteq[k]$ use one common sweep, others get private uniform outputs. Only the full set contributes on $f$, so alternate all $P_A$ with sign $(-1)^{k-|A|}$. Endpoints determine paths. A path using no other path's switches has probability $1/n$ independently of the remaining constraints, so toggling it cancels those entries.

Retain only entries with no isolated paths in each matrix $M_A$. A row sum of $M_AM_A^*$ is bounded by the probability of no isolates on a fresh reverse trip, after dropping the first leg constraint and allowing noninjective returns. Freeze the return permutations, using common bits across all possible starts for each private trip. Each start can meet at most $2d$ starts per network. At the midpoint use distinct vertices for distinct networks, with weights $|A|/n$ for the shared one and $1/n$ for each private one. Their occupation probabilities satisfy the product bound since a fair switch averages single-site marginals and increases their product while leaving double occupation unchanged. Thus $\Delta=2dk/n$.

Count rooted plane spanning forests without singleton components. For $j\le k/2$ components there are at most $4^k$ ordered shapes. Divide by $j!$ while embeddings are still injective, then relax injectivity. Summing leaves costs $\Delta$, roots cost $k$. This gives $4^k\sum_j k^j\Delta^{k-j}/j!$. Apply the row bound and triangle inequality over $2^k$ matrices before squaring.

## Limits

CHECKED. For the trace version in the second source, there is a finite-population correction. Couple all subsets of $k$ distinct uniform starts in one sweep. If $e(S)$ counts their shared switches, the squared Hilbert–Schmidt norm of the $|S|$-tuple kernel equals $E[(n)_{|S|}2^{e(S)}/n^{|S|}]$. Expand the factorial as a product choosing at most one earlier predecessor per tag, each edge costing $-1/n$. Binomial inversion keeps only unions of encounter edges and predecessor edges covering every tag. At $k=2$ the trace difference is $(d-1)/n$, using contact probability $d/(n-1)$. Omitting the correction gives the wrong value. I did not check the later dimension summation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing on a centered expansion for a slab. First show a singly supported component integrates to zero in the actual conditional reference. Then bound the sum of contact weights at a vertex after blocking at fixed physical scale. A contribution of order one from each ultraviolet neighbor, or a summation over paths that removes the gain, kills this estimate. The bound alone is insensitive to the gauge group.
