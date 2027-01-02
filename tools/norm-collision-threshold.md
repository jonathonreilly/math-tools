---
name: A denominator threshold for repeated squared norms
does: Separates almost-injective from highly repetitive norm maps on random lattice cosets using one weight per split prime.
use_when: An unweighted pair count loses a logarithm because unusually representable values dominate the average.
kind: concentration
field: Discrete geometry and sieve theory
status: proved
checked: CHECKED by Codex — pair factorization, density at split primes, moment budget, both sides of the transition and the dyadic sum
source: https://github.com/Javilop/erdos-653-shifted-grids/blob/b4ae8615c5c56c3b163c68c46d69aeb0a3565444/paper.pdf §1 Lemma 1, pp. 2–4, especially (1)–(3)
found: 2026-12-26
---

## Statement

PROVED for the paper's scale. Let integers $L\to\infty$, $S=\log\log L$, $h\sim10^{-4}S^{1/3}$, $\gamma=\log2$. Let $q$ be odd squarefree with $\log q\le100S$ and $\sum_{p\mid q}1/p\le1$. Take a random vector $r$ modulo $q$ with $\gcd(|r|^2,q)=1$ and every atom of probability $\le2/q^2$. With $X=Lq$, let $B_r$ be the integer vectors in $[-X,X]^2$ congruent to $r$ modulo $q$, and $N_r$ the number of their distinct squared norms. Then
$$
\begin{aligned}
\log q\le\gamma S-\gamma S/(9h)&\implies E N_r\ll L^2e^{-390h},\\
\log q\ge\gamma S+\gamma S/(9h)&\implies E(|B_r|-N_r)\ll L^2e^{-390h}.
\end{aligned}
$$
Both quantities being estimated decrease on passing to subsets. A successful choice thus works simultaneously for all subboxes.

## Why it works

Let $\omega(a)$ count distinct prime factors $1\bmod4$. Outside $O(X^2e^{-390h})$ vectors in the full square, a positive norm $a$ has $|\omega(a)-S|\le\Delta=S/(64h)$. Indeed take $k=400h$ rounded up and count split primes through $X^{1/(10k)}$. Their local probabilities are $(2p-1)/p^2$ by two lines. CITED Mertens gives sum $\mu=S-\log(10k)+O(1)$. The centered moment of order $2k$ differs from the independent moment by $O(X^{-3/5})$ by expanding at most $X^{1/5}$ tuples with period at most $X^{1/5}$. The independent exponential moments at $\pm\sqrt{k/\mu}$ are at most $e^k$, hence the even moment is at most $(32k\mu)^k$. The remaining primes cost $O(k)$. CHECKED. The resulting base $128k\mu/\Delta^2$ tends to $128\cdot400\cdot64^2\cdot10^{-12}<10^{-3}$.

For small $q$, every ordinary norm has at least $2^{S-\Delta}$ representations by CITED sums of two squares. They lie in a doubled box in at most $\prod_{p\mid q}(p+1)\le eq$ residue classes because the norm is a unit. Divide this capacity by the multiplicity. The exceptional vectors cost $O(L^2e^{-390h})$ in expectation.

For large $q$, count ordered pairs $z\ne w$ of equal norm and equal residue in the full square **with weight** $2^{-\omega(|z|^2)}$. Write $z-w=qg(a,v)$ with $g>0$, $(a,v)$ primitive. Then $z+w=j(-v,a)$, so
$$4|z|^2=(a^2+v^2)(q^2g^2+j^2).$$
For $T\le|(a,v)|<2T$ use $|a|,|v|\le2T$, $g\le4X/(qT)$, $|j|\le4X/T$. Drop primitivity and parity. There are $O(X^2/q)$ choices. Put $D=\min(T,X/(qT))$ and let $m$ be the next even integer at least $20\log\log X$. The mean weight is $O(m/(1+\log^+D))$.

CHECKED. For $D>2^{2m}$ use split primes $p\le Y=D^{1/(2m)}$ away from $q$. In the four-variable box the probability of dividing the product modulo $p$ is $\rho_p=1-(1-(2p-1)/p^2)^2$. Toss a fair coin per hit and bound survival by even Bonferroni to order $m$. Moduli $\le\sqrt D$ give relative errors $O(D^{-1/2})$, totaling $O(D^{-1/2}\log Y)$. The independent survival product is $O(1/\log Y)$ since $\sum\rho_p/2=\log\log Y+O(1)$. The absolute omitted tail is bounded by $\sum_{i>m}(\sum\rho_p/2)^i/i!\ll(\log X)^{-3}$. Smaller $D$ uses weight one. Summing the bound from both ends of the dyadic range costs $O((\log\log X)^2)$ in total. Restore the weight only on ordinary norms and multiply by the atom bound to get $O(L^2 S^2 2^{S+\Delta}/q)$. In both regimes the margin in $S/h$ dominates $390h$.

## Limits

The transition interval is left open. The large-modulus conclusion is an expectation, and only intersection with one random coset is charged. Treating the two endpoints as independently sampled would give an incorrect extra $q^{-2}$. I did not audit the downstream score smoothing.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The multiplicity is controlled by exact arithmetic of planar norms.
- Erdős 653 (2026-12-26) · PROVED use with [denominator-bands](denominator-bands.md). A finer spacing of score bands needs concentration on a narrower scale than the present $\Delta$.
