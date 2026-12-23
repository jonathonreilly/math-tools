---
name: Greedy packing with an overlap correction
does: Lower-bound a disjointness probability by pricing repeated intersections against propagated displacement.
use_when: Shapes have fixed orbit counts and a few large shapes would spoil a worst-size estimate.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex rederived the resampling bound, weighted trace and one-orbit comparison by hand. No source Lean replay.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000108-short-proof-mirror-theorem/short-proof-mirror-theorem.pdf §§3–4, pp. 6–11
found: 2026-12-22
---

## Statement

**PROVED** (§3). A finite group acts on a finite set with orbit sizes $N_c$, $N=\min_c N_c$. Fix $B_0=F$. Draw independent invariant random nonempty subsets $B_1,\ldots,B_h$ with deterministic counts $n_{ic}$ in each orbit. Include $F$ in the counts. Write $n_i=\sum_c n_{ic}$ and $\sigma_{ic}=\sum_{j=0}^i n_{jc}$, with $\sigma_{hc}\le N_c$. Order the random sets by decreasing size, the first $k$ of size at least two. Choose $w_1\ge\cdots\ge w_k\ge2$ such that for $1\le i\le k$

* $|B_i\cap B_j|\le w_i$ almost surely for $1\le j<i$,
* $\Pr(x,y\in B_i)\le w_i/N$ for different points $x,y$.

One can always take $w_i=n_i$. Put $w_0=w_1$ if $k>0$, zero otherwise. Set
$$
 s=N^{-1}\sum_{i=0}^k w_i n_i^2,\quad m=N^{-1}\sum_{i=1}^k n_i(n_i-1),\quad
 \gamma=\sum_{0\le j<i\le k}\mathbb E(|B_i\cap B_j|-1)_+.
$$
If $s\le1/8$, the probability $Z$ of pairwise disjointness including $F$ satisfies
$$
 Z\ge e^{\gamma/3-4sm}\prod_{i=1}^h\prod_c(1-\sigma_{i-1,c}/N_c)^{n_{ic}},
 \qquad 0^0=1 .
$$
For one orbit, with $p=\sum_{i=1}^h n_i$, this is at least $e^{\gamma/3}(N-|F|)_{\underline p}/N^p$, using falling factorials. In particular arbitrary independent uniform left translates of prescribed finite-group shapes qualify.

## Why it works

**PROVED** (§4). Randomize $F$ by a common symmetry, then successively draw each shape conditioned to miss the occupied union. Denote the conditional acceptance probabilities by $a_i$. The change of measure gives $Z=\mathbb E_{\rm greedy}\prod a_i$. Use Jensen on this product. To estimate the mean acceptance for a fixed test shape, take the product of the separate martingale forecasts of vacancy at its points. Telescope twice. The linear terms have zero mean. When two points are covered in the same step, both forecasts fall to zero and their increments have positive product. Counting pairs from the first covered point retains at least $13\gamma/15$ in total.

**CHECKED**. For shape $i$, write $u_i=\mathbb E1_{B_i}$, $K_i$ for the off-diagonal part of $\mathbb E1_{B_i}1_{B_i}^{T}$. A newly forbidden point forces a redraw only on a hit. The other removed sites and the fresh draw therefore propagate pointwise oscillations by at most $I+L_i$, $L_i=\theta K_i+\theta^2u_i u_i^T$, $\theta=16/15$. Indeed the ordered sizes give $n_i\sum_{j<i}n_j/N\le s/2$ for nonsingletons, bounding each conditioning density by $\theta$. The row sum of $\sum_{i=1}^k L_i$ is at most $(\theta+\theta^2)/16$. Its geometric series including identity costs less than $1.16$.

The useful saving comes from $\|\sum_{i=1}^k K_i/\sqrt{w_i}\|_F^2\le m+2\gamma$. Diagonal contributions use the codegree bound. Each cross trace counts $\mathbb E Y(Y-1)$ for intersection size $Y$, at most $\sqrt{w_iw_j}\mathbb E(Y-1)_+$. This pays for two factors in the displacement cycles. The paper bounds the total adverse drift by $\theta s(3.4\gamma+2.81m)$ and the log Jensen loss by $0.39sm$. Passing to logs costs another $\theta$ on adverse drift. For one orbit compare each power with sampling without replacement, then use $\prod_i (N)_{\underline{n_i}}\le N^p e^{-m/2}$ over the random sets and $4s\le1/2$.

## Limits

**CHECKED**. The overlap credit uses independent original draws. Applying it directly to already conditioned shapes changes the pair traces. Singletons go last and contribute exactly their displayed factors. For a fixed forbidden set and one two-point translate with disjoint forbidden translates, the actual success probability is $1-2|F|/N$, below the independent-point benchmark if $|F|(|F|+1)>N$.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, failed for dense winding supports. Even one shape of volume comparable to $D^3$ in $D^4$ sites violates the size budget with $w_i\ge2$. A dilute gas of separately translatable defects could pass, but one would still need positive weights and a comparison between the two tori. The packing argument applies equally to abelian labels.
- Random packing (2026-12-22) — **ARGUED**, open. In dense translate packing ask whether the actual intersection and codegree bounds keep $s$ small after the cubic size test fails. A single shape with a large translation stabilizer is the first check.
