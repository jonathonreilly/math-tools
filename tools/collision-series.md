---
name: Extracting low levels from a positive collision series
does: Remove unused labels by an exponential generating function while retaining positive edge counts.
use_when: Endpoint data determine every marked path and each binary collision saves one independent bit.
kind: counting
field: Representation theory and random walks
status: proved
checked: Derived the coefficient transform, component series and uniform exponent with the finite population term (Codex, by hand)
source: OpenAI 238 [§14, positive tuple collision series and spectral bins](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Compatibility-entropy-and-the-spectrum-of-a-Thorp-sweep-September-26-2026/paper.pdf) and OpenAI 238 [§5, encounter forests](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-four-row-permanent-inequality-and-permutation-moments-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. For a single binary cube sweep (each coordinate used once) on $n=2^d$ labels with an independent fair swap decision on each active edge, let $R_j$ be the squared Hilbert–Schmidt norm of its ordered distinct $j$-tuple transition matrix, $R_0=1$. Let $h_s$ count subsets of edges of its realized collision graph whose incident vertices number exactly $s$, including $h_0=1$. An edge joins two labels sharing a switch. Then

$$
 \sum_{j=0}^n R_j z^j/j!
 =\mathbb E\sum_{s=0}^n h_s(z/n)^s(1+z/n)^{n-s}.
$$

If $T_\lambda$ is the averaged sweep on an irreducible $S_n$-type and $f^{\bar\lambda}$ the tableau count after removing its first row, for $k\le n/2$,

$$
 B_k:=\sum_{n-\lambda_1=k} f^{\bar\lambda}\|T_\lambda\|_{\rm HS}^2
 = k![z^k]e^{-z}\sum_j R_j z^j/j! .
$$

For all sufficiently large $n,\ 1\le k\le n^{0.62}$, $B_k\le n^{-0.01k}$.

## Why it works

CHECKED. For a uniform marked set of size $j$, the sampled endpoint probability is $n^{-j}2^{e}$ with $e$ the number of internal edges, since routes are forced. Count its edge subsets and multiply by $(n)_j$. A support of size $s$ is retained with probability $(j)_s/(n)_s$. Summing gives the first formula. CITED branching gives $R_j=\sum_{k\le j}\binom jk B_k$ for $j\le n/2$, by independent interleavings in the remaining skew shape.

CHECKED. Drop $s>k$ before estimating on $|z|=r=kn^{.015}$. The prefactor $e^{-z}(1+z/n)^n$ costs $\exp[O(r^2/n)]$. The graph has degree $d$, and a $u$-set spans at most $u\log_2u/2$ edges by the binary split in [rotated closures](rotated-closures.md). A spanning walk and then an edge subset cost at most $n d^{2u}u^{u/2}$ choices for a connected component. Drop disjointness between components and exponentiate. The log cost is at most

$$
 \sum_{u=2}^k n\left(d^2\sqrt u\,r/(n-r)\right)^u=o(k).
$$

Indeed the terms below 40 cost $O(d^4r^2/n)=o(k)$, and thereafter the base is at most $n^{-.05}$ eventually. Cauchy's coefficient bound gives $k!r^{-k}e^{o(k)}$.

## Limits

CHECKED. The factor $e^{-z}$ acts together with the finite-population polynomial. Replacing the latter by $e^z$ changes even the second coefficient. This controls a weighted level, not the regular trace. I did not check the dense spectral-bin argument.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, diagnostic only. A linked cluster analogue needs a graph with positive weights counting all internal identifications. Check the first two recoupling coefficients of a blocked character expansion. Signed activities or exponentially many routes per marked endpoint defeat this positive counting argument.
