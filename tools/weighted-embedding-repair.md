---
name: Weighted repairs of a partial graph embedding
does: Embeds in a complement even when the product of the two maximum degrees exceeds the host order by a logarithmic factor.
use_when: A greedy step produces a few conflicts and neighborhoods in the forbidden color contain no large biclique.
kind: counting
field: Ramsey theory
status: proved
checked: CHECKED by Codex — list weighting, simultaneous reverse moves and logarithmic budget
source: https://github.com/Javilop/erdos-567-subdivision/blob/d09ab6240a3d75d533760c2a4b227881c57598a9/paper.pdf §2 Lemma 1 pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. Fix integer $s\ge2$. Color the pairs of $R$ vertices red or blue, with red maximum degree at most $Q$ and no red $K_{s,s}$ inside any red open neighborhood. Let $G$ be a simple graph on at most $R/4$ vertices, maximum degree at most $k$. For real $x$ sufficiently large depending on $s$, assume
$$1+\max(k,Q)\le R x^{-1/8},\qquad kQ/R\le2^{-10}\log x.$$
Then the number $Z(G)$ of injective labelled blue embeddings satisfies $Z(G)\ge x^{-1/20}RZ(G-v)$ for each vertex $v$. In particular an embedding exists.

## Why it works

Put $K=\max(1,kQ/R), L=\lceil8K\rceil,\lambda=x^{-1/20}, b=\lambda/(16K)$. Pick a uniform embedding of $G-v$ and unused position $y$ (space $\Omega$). At most $2K$ neighbors of $v$ conflict in expectation. By induction, the probability a fixed neighbor has fewer than $bR$ legal placements with the other images held still is at most $b/\lambda$. Given the embedding, conflict costs at most $2Q/R$. Thus at least half the pairs have $\le L$ conflicts, each with a large list. Move those vertices in fixed order using original lists, avoiding old images, $y$, previous new images and red neighbors of $y$ and previous new images. The loss per list is $\le(L+2)(Q+1)=o(bR)$.

On successful outputs $\Omega_0$ give each possible old conflict position weight reciprocal to its vertex's new list size, using lists of size $\ge bR/2$ only. Let $P$ be the sum of option weights. Forward repairs have total weight at least $4^{-L}$ per good input. Thus $|\Omega|/(2\cdot4^L)\le\sum_{\Omega_0}\sum_{j\le L}P^j/j!$.

CHECKED. For $P\ge1$ sample $2L$ options independently proportional to weight. Each vertex or position has mass $\le\rho=2\max(k,Q)/(bR)$. The red-pair probability $\theta$ satisfies $\theta^s\le(\binom s2+s-1)\rho$ by Jensen and the common-neighbor bound on distinct samples. With probability at least half all reverse moves are compatible. Given the reversed input, the conflict set is known. Removing these images enlarges each list by at most $2L(Q+1)$, so summing possible old placements costs at most $2^{2L}$ per order. Hence $\sum_{\Omega_0}P^{2L}\le(1+2(2L)!2^{2L})|\Omega|$. Split at $P=L$ and apply Schwarz to get $|\Omega_0|/|\Omega|\ge[36(L+1)^2 256^L]^{-1}>2\lambda$ since $8\log(256)/1024<1/20$.

## Limits

The local biclique restriction is used on the reverse distribution, not on the full host. The large-$x$ threshold depends on fixed $s$. I did not recheck all target partitions in the final Ramsey theorem.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Moving a link changes its neighbors' densities rather than just deleting a bounded set of forbidden positions.
- Erdős 567(iii) (2026-12-26) · ARGUED, open for general linearity. Test the residual degree product after removing the high-degree core.
