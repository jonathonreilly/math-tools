---
name: Mirrored exploration for uniform ancestral sums
does: Upgrades bounded-label concentration to labels dominated by offspring count using only a second offspring moment.
use_when: The spine has finite mean but may lack variance and the maximum is over every vertex.
kind: concentration
field: Conditioned Galton–Watson trees
status: proved
checked: CHECKED here by adding left and right waiting slots and recomputing the size-biased tail mean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Brownian-continuum-random-tree-limits-of-finite-Fortuin-Kasteleyn-maps-above-four-September-24-2026/main.pdf — §5, conditioned trees, spine law and uniform marked path sums
found: 2026-12-22
---

## Statement

**PROVED.** Let a plane Galton–Watson tree with offspring probabilities $p_k$ on even nonnegative integers have $p_0p_2>0$, mean one, variance $0<\sigma^2<\infty$. Condition on odd total size $N$ and, given offspring counts, mark vertices independently with law $L_k$ at degree $k$ (number of children). At each strict ancestor of vertex $v$ let $i$ be the child leading to $v$. For fixed measurable $0\le b(k,i,A)\le k$ put $\mu_b=\sum_kp_k\sum_{i=1}^k\int b(k,i,A)dL_k(A)$. Then
$$\max_v\left|\sum_{\text{ancestors of }v}b(k,i,A)-\mu_b\,\mathrm{depth}(v)\right|=o_P(\sqrt N).$$

## Why it works

**CITED** the conditioned-tree joint height and preorder walk limit implies maximum height $O_P(\sqrt N)$ and uniform walk error $o_P(\sqrt N)$ relative to $(\sigma^2/2)\mathrm{depth}$. The same holds for the reversed child order. **CHECKED** their waiting-slot counts along a path add to $\sum[(k-i)+(i-1)]=\sum(k-1)$. Thus the full sum of $k$ is uniformly $(1+\sigma^2)\mathrm{depth}+o_P(\sqrt N)$.

For bounded labels the expected unconditioned count of bad depth-$h$ paths equals the iid spine failure probability, with joint mass $p_k L_k(dA)$ for each $i$. For $h\le C\sqrt N$ bounded differences cost $O(e^{-c\sqrt N})$, absorbing the polynomial penalty of conditioning on size. Subtract this estimate for $k1_{k\le R}$ from the full sum. The remaining slope is $\sum_{k>R}k^2p_k\to0$. It controls the discarded label and its mean. Take $N$ large before $R$.

## Limits

The mirrored tree needs shape symmetry, not mark symmetry. No third offspring moment is paid. The external joint limit and size local limit have not been replayed. The argument does not control a label growing faster than $k$.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct use. A branching expansion would need a positive tree law with a deterministic envelope representable by two walks. A shared subcluster counted along multiple branches breaks the path identity.
