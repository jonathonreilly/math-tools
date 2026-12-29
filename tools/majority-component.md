---
name: Counting by the forced majority component
does: Reduce successful white-set counts in a dense graph to local component profiles and an exact exterior cost.
use_when: Every valid first move confines all but one unprocessed vertex to a single sparse component.
kind: counting
field: Graph forcing
status: proved
checked: CHECKED by Codex on the exceptional first move and the exterior packing equality.
source: https://github.com/ksoliton/zf4-zero-forcing/blob/9dcf6fe82ec9780b090a4b61871916fe371cc34e/paper/paper_en.pdf §4.1, Propositions 4.1–4.2, pp. 8–9
found: 2026-12-28
---

## Statement

PROVED. Let $8\le n\le51$, $H$ simple of order $n$, $\Delta(H)\le4$, $G=\overline H$. A blue vertex forces its unique white $G$-neighbor blue. Let $c_j$ count initial white $j$-sets that can be emptied. For each nontrivial connected component $C$ of $H$ of size $k$, let $a_j(C)$ count sets reducible to at most one white by forcing in $G[C]$, and $b_j(C)$ count these sets contained in some open $H[C]$-neighborhood. Put $\tau_C=\binom k2-a_2(C)$ and let $r$ count isolates of $H$. Then
\[
 c_2=\binom n2-\binom r2-\sum_C\tau_C,\qquad
 c_j=\sum_C[a_j(C)+(n-k)b_{j-1}(C)]\quad(3\le j\le5).
\]
For a fixed nontrivial $C$, the maximum $c_2-c_3$ over exteriors is $\binom n2-\tau_C-a_3(C)-(n-k)b_2(C)-\lfloor(n-k+1)/3\rfloor$.

## Why it works

A first force leaves $j-1$ whites in its source's $H$-neighborhood. For $j\ge3$ that strict majority determines $C$. The outside white, if present, must leave first. A singleton can always be cleared in $G$. A failed pair consists of twins, indistinguishable by all other vertices.
 
CHECKED for each other component of size $s\ge3$, the graph of pairs sharing an $H$-neighbor has at most two components by even walks. Its $s-2$ or more edges cost at least one each in $\tau$ or the triple contribution. This costs at least $s/3$. Size two costs one, and isolates cost $\binom r2\ge(r-1)/3$. Round up. Pack triples as three-vertex paths, leave one isolate or a single edge for remainders one or two. Each path costs one twin pair and no triples.

## Limits

For two whites there is no strict majority. Counting neighborhood witnesses with multiplicity would overcount. The paper credits earlier component and packing arguments. I did not verify the large enumeration.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Disjoint component additivity and a forced first move are missing in the Wilson integral.
