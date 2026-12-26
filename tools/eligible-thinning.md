---
name: Halving fractional chromatic number with fixed eligibility
does: Spend a controlled number of stable sets to halve a fractional coloring bound even when each trial can cover only designated vertices.
use_when: A predetermined color partition has to work on many possible induced remainders.
kind: local-to-global
field: Graph minors and list coloring
status: proved
checked: Codex checked the order of the sampling, the dual-weight loss on private sets and the total number of bins.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-linear-list-coloring-bound-in-terms-of-the-Hadwiger-number-September-23-2026/paper.pdf §§2–3, eligible thinning, private models and global color bins
found: 2026-12-26
---

## Statement

PROVED. There is an absolute positive integer $B$ such that for sufficiently large integers $t$, real $1\le n\le t^{11/10}$ and $t/\log t\le r\le4t$, the following holds uniformly. A finite simple graph $P$ on at most $n$ vertices has no $K_t$ minor and has fractional chromatic number $f(P)\le r$ (minimum total weight of stable sets covering each vertex to weight one). Put
$$y=\max(1,t/r),\qquad N=\lceil Br\log(2y)\rceil.$$
For **any** fixed $E_1,\ldots,E_N\subseteq V(P)$ containing each vertex at least $N/2$ times, there are stable sets $I_j$ of size at most $\lceil n/r\rceil$ with
$$f(P-\bigcup_j(I_j\cap E_j))\le r/2.$$

CITED in §2. Use $f(G)\le4h(G)$ where $h$ is the largest clique minor order, extraction of a $k$-connected subgraph losing at most $6k$ colors if $\chi\ge7k$, and disjoint connected realizations of any grouping of $m$ terminals under $\gamma m$ connectivity for some absolute integer $\gamma\ge1$. I did not verify these inputs.

## Why it works

PROVED. Thin a fractional sampling law to vertex marginals $1/r$, split every sample into pieces of size $\le\lceil n/r\rceil$ duplicating its mass, then pad by the empty set to mass two and divide by two. The split mass is at most $1+\mathbb E|I|/\lceil n/r\rceil\le2$. Independent draws leave each vertex in the remainder $W$ with probability $\le p=(2y)^{-B/4}$. Set $k=\lceil10^6\gamma ty\rceil$, $x=\lfloor r/200\rfloor$ and $q=\lceil t/x\rceil^2$. Choose $B$ so $2kp\le r/1000$ and $q^2p\le10^{-4}$. For up to $q$ copies, bounded differences of size $2\lceil n/r\rceil$ give tail $\le2e^{-t^{7/10}}$ for any fixed positive multiple of $r$ in a fixed-set count for their union or in $f$ of a single fixed restriction.

If every outcome fails, first split recursively at separators smaller than $k$ until reaching $k$-connected pieces or order $\le2k$. There are $O(n^2+1)$ nodes by the potential order minus $k$ on large nodes. The separators retain fewer than $r/100$ vertices simultaneously with high probability. If all large leaves had expected residual $f\le r/4$, all leaves would have residual $f<0.3r$ with high probability. Replace each survivor by an $m$-clique with complete joins for old edges. The whole graph needs more than $mr/2$ colors. Each leaf uses fewer than $0.31mr$ for large $m$ by rounding fractional weights. Extraction at $\lceil mr/50\rceil$ connectivity forces a subgraph needing more colors than any leaf but unable to cross a separator. Thus fix a highly connected leaf with expected residual $f>r/4$.

CHECKED. Take $q$ fresh copies. For copy $i$ fix optimal dual vertex weights **using only that copy**. Their mass exceeds $r/5$ with high probability. The expected proportion lost to the other copies is at most $(q-1)p$ conditional on this copy. Markov and a union bound cost $4q(q-1)p$ for losing more than one quarter somewhere. The private parts therefore retain feasible weight $>r/8$ and give disjoint $K_{2x}$ models. PROVED. The [matching tests](matching-cut-tests.md) leave a $\lfloor k/32\rfloor$-connected complement with at least $k/2$ neighbors there for every vertex. Split $t$ labels into blocks of size $\le x$. Assign a separate model to each block and each pair of blocks. Join bags of the same label through distinct neighbors in the complement using terminal grouping. At most $2xq\le806ty$ terminals suffice. This creates the forbidden minor.

## Limits

CHECKED. At levels $r_j=4t\,2^{-j}\ge t/\log t$ allocate $N_j$ bins and another $16t$ for cleanup. Their count is $O(t)$ since $\sum (j+1)2^{-j}=4$. Hash each actual color once into all these bins uniformly and independently. Lists of sufficiently large constant times $t$ hit half of every block simultaneously by a union bound over missed subsets. This defines eligibility once for all remainders. Below $t/\log t$ the cleanup misses each remaining vertex with probability at most $t^{-8}$. The argument uses the small order bound in both concentration and testing. It gives existence and does not prescribe a polynomial-time selection algorithm.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A fractional cover by independent link sets is possible on a lattice, but halving that cover cost gives no contraction of the Gibbs correlations.
