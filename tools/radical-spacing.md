---
name: Square-root spacing with the exact resonances retained
does: Bounds short integer averages of weighted radical phases uniformly in the starting point.
use_when: Distinct frequencies can coincide modulo one and an off-diagonal spacing argument drops the squares.
kind: bound
field: Lattice point discrepancy
status: proved
checked: Codex checked the discriminant count and removed the block logarithm by triangular averaging
source: https://hexagonmath.org/2612.08070v1 §2, spacing and mean-square lemmas, then §3 for the disk approximation
found: 2026-12-26
---

## Statement

**PROVED.** For $K\ge1$, $0<\delta\le1/2$, $\epsilon>0$, the number of ordered pairs of integers $K\le k,l<2K$ with $\|\sqrt k-\sqrt l\|_{\mathbb R/\mathbb Z}\le\delta$ is $\ll_\epsilon K^\epsilon(K+\delta K^2)$.

**CHECKED** refinement of the paper's elementary block estimate. For any $H\ge1$ consecutive integers $n$ and $|a_k|\le A K^{-3/4}$ on this block, zero elsewhere,
$$
\frac1H\sum_n\left|\sum_k a_k e^{2\pi i n\sqrt k}\right|^2
\ll_\epsilon A^2 K^\epsilon\big(K^{-1/2}+K^{1/2}/H\big).
$$
The paper's displayed elementary estimate carries $\log(2H)$ in the second term.

## Why it works

**CHECKED.** Order $k\ge l$. Nearest integer $r=0$ costs $O(K+K^{3/2}\delta)$. Otherwise $1\le r\ll\sqrt K$. Put $z=k-l-r^2$, $D=z^2-4r^2 l$. Then $|z|\ll r\sqrt K$, $|D|\ll rK\delta$, and the triple determines the pair. At $D=0$, $2r\mid z$ costs only $O(K)$ altogether. Otherwise modulo $q=4r^2$ there are $\ll_\epsilon q^\epsilon\sqrt{(D,q)}$ roots for $z$, by separating the prime-power valuation before counting unit roots. Summing the gcd weight over $1\le|D|\le B$ costs $\le2B\sum_{d\mid q}d^{-1/2}$. There are $O(\sqrt K/r)$ periods. Sum over $r$ and reduce auxiliary epsilons.

For the refinement center at the first integer $N$ and dominate the interval indicator by $2(1-|n-N|/(2H))_+$ on all integers. After division by $H$ the absolute Fourier weight is at most $4\min(1,(2H\|\theta\|)^{-2})$ by squaring a geometric sum. Use the spacing bound at $1/H$ then on doubling shells. The linear growth in the shell radius is summable against the squared decay. Multiply by $A^2K^{-3/2}$. For radii above $1/2$ use the total count.

## Limits

**ARGUED.** This improves one block only. I have not propagated it through the smoothing and truncation choices for the quantitative theorem. The paper also notes a CITED stronger spacing result. No pointwise disk estimate follows.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** Euclidean transfer powers are real decays and have no circular phase spacing.
- **Gauss circle problem (2026-12-26), open.** Try the smoother block majorant on shorter sampling intervals. The term $K^{1/2}/H$ shows where it ceases to yield small tails.
