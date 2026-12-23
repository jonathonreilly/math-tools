---
name: Stopping test for scores over interleavings
does: Certify strict positivity over arbitrarily long exterior lists using a finite prefix search.
use_when: An additive score increases when named elements move later and unknowns impose nested prerequisites.
kind: computation-to-proof
field: Poset probability
status: proved
checked: CHECKED the fixed-suffix factorization and strictness case, no certificate replay
source: https://hexagonmath.org/2612.05828v1 §§6.5–6.6 pp. 9–11, Lemma 6
found: 2026-12-22
---

## Statement

PROVED. Interleave linear extensions of a finite poset $P$ with an ordered exterior list. Before exterior entry $j$, require an ideal $G_j$ to have appeared, with the $G_j$ nested. A named point $i$ contributes $c(V,i,r)$ where $V$ is the ideal just after adding it and $r$ its rank, nondecreasing in $r$ for fixed $V,i$. Allow a constant and a mark decided at the first exterior entry. For each history of length $k$, let $N_k(U),A_k(U)$ count and sum scores of legal prefixes using exactly ideal $U$ and all $k$ entries, including only scores already decided. Require $A_k(P)>0$ at every visited node. Visit all first ideals. For $k\ge1$ compute
$$L_k(P)=0,\quad L_k(U)=\min_{i:V=U\cup\{i\}\text{ covers }U}\{c(V,i,k+2+|U|)+L_k(V)\}.$$
Visit a next ideal $G$ only if some $U\supseteq G$ has $A_k(U)+N_k(U)L_k(U)<0$. If the search terminates, every allowed finite exterior list has positive total score.

## Why it works

Compute prefix tables by removing a legal last symbol. For a named maximal $i$ outside $G_k$, add the smaller sum plus its count times the new score. For an exterior last symbol use the preceding history if $G_k\subseteq U$, charging any newly settled mark. For pruning, fix the suffix starting at the next exterior entry. Every compatible prefix with this $U$ can be used. Packing all later named points immediately after that entry lowers their cost. The group $U=P$ always occurs and supplies strictness.

## Limits

Termination is an input. Dependence on earlier order beyond the recorded ideal may invalidate the product of counts. The article's special certificates and its separate width-two Lean claim were not replayed.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested for positive ordered expansions. Reject if the signed contributions depend on the interior order or packing can increase cost. The source targets the 1/3–2/3 problem for posets.
