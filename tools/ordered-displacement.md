---
name: A common last slot for ordered absorption
does: Insert any one of several candidates into the same fixed vertex set while preserving endpoints and the entire edge-color word.
use_when: A path has prescribed colors by position, so adding a detour would shift all later constraints.
kind: construction
field: Randomly perturbed graphs
status: proved
checked: CHECKED by Codex by counting available common neighbors and following the displaced vertex.
source: https://arxiv.org/pdf/2612.40893v1 §9.1 Lemma 9.2 and §9.3 Lemma 9.5, pp. 28–31, Fig. 3
found: 2026-12-26
---

## Statement

PROVED for $D=256$. Fix $0<\alpha<1/2$, $0<\theta\le\alpha^2/2000$ and sufficiently large $n$. On the same $n$ vertices let $G_c,R_c$ be simple graphs for each $c\in[n]$, with $\delta(G_c)\ge\alpha n$ and every disjoint pair of $\lceil\theta n\rceil$-sets joined by an edge of $R_c$ for every $c$. Given $L\subset F$, $|L|=D$, $|F|\le\alpha n/20$, and any word of $h=5D+2$ colors, there are $h$ vertices $B$ outside $F$ and fixed endpoints in $B$ such that for every $w\in L$ a simple path on exactly $B\cup\{w\}$ spells the word in $G_c\cup R_c$. Colors may repeat.

## Why it works

CHECKED. For the last two colors $a,b$ choose $u,v$ outside $F$ with at least $\alpha^2n/2$ common intermediates by summing $b$-degrees out of the $a$-neighbors of $u$. Reserve $\lfloor\alpha^2 n/8\rfloor$ of them. For each $w_i$ choose disjoint sets of $k=\lceil\theta n\rceil$ unused deterministic neighbors outside the reserve and forbidden vertices in its two slot colors. Each set misses fewer than $k$ reserved vertices under the corresponding $R_c$. Hence a fresh reserved $z_i$ connects to some $p_i,q_i$ in these sets, giving two choices of middle vertex.

Connect $q_i$ to $p_{i+1}$ (last to $u$) by three prescribed edges. Two disjoint fresh deterministic neighbor sets have a middle edge of the required color. The exclusions cost at most $|F|+\alpha^2n/8+4D+2$, leaving more than $2k$ neighbors. Use $w_j$ instead of $z_j$ only in slot $j$, then finish with $u,z_j,v$. The same count works for any fixed $D$.

## Limits

Needs one insertion, not a choice of arbitrary subsets. The paper uses a separate matching construction for multiple insertions. I did not check its global probability bounds.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no viable use seen. The dense common-neighbor supply already fails for the bounded-degree lattice graph.
