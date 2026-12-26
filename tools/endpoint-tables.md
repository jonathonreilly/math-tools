---
name: Ramsey thinning by residual truth tables
does: Make interval endpoints invisible to finitely many total tests without fixing the earlier bits or losing a movable coding bit.
use_when: A construction must leave a prefix untouched and tolerate later changes to both ends of a block.
kind: logic
field: Computability theory
status: proved
checked: CHECKED by Codex for the Ramsey recursion, omitted pattern and movable bit.
source: https://arxiv.org/pdf/2612.40960v1 §§3.1–3.5, Lemma 3.2, pp. 5–6, requirement on p. 8 and Claim 3.8 on p. 10
found: 2026-12-26
---

## Statement

PROVED. For $0\le p\le u$, $q\ge1$, $k\ge2$ and total $F:\{0,1\}^u\to\{0,1\}^q$, let $C=2^{q2^p}$. Given at least $C^{C(k-1)}$ possible endpoints in $\{p,\ldots,u\}$ one can effectively find $k$ of them forming a set $H$ and one table $G$ on $p$ bits with
\[
 F(\sigma\,0^{i-p}1^{j-i}0^{u-j})=G(\sigma)
\]
for every prefix $\sigma$ and $i<j$ in $H$. For $q>p$ some output pattern is impossible on all these inputs. For $k\ge3$, any $a<b<c$ in $H$ allows a bit at position $b$ (zero-based) to toggle without changing the output, by choosing $[a,b)$ or $[a,c)$.

## Why it works

CHECKED. Color each pair by the entire induced table on the earlier bits. There are at most $C$ colors. CITED finite Ramsey theorem, or use the recursion bounding a multicolor clique threshold for sizes $k_i$ by the sum of the thresholds with one size decreased in turn, via the color neighborhoods of a vertex. With a size one the bound is one, hence $C^{\sum_i(k_i-1)}$ suffices. Exhaustive search terminates. The resulting range has size at most $2^p$. Work backwards across successive blocks, treating the common table as the input table at the previous step. Any later thinning preserves each identity.

PROVED application. The paper codes finiteness by extending distinct initial restrictions of one column function. If extended infinitely often they all become that earlier function, losing minimality. Triples move strictly left to permit reassignment on still empty indices.

## Limits

Requires total tables. A bounded-use algorithm terminating only on the intended oracle need not yield any such coloring. The endpoint budget iterated over injuries is enormous. I did not independently verify the full numbering construction.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen. Discretizing continuous Wilson data to finitely many output bits would need a uniform error bound, and the permitted number of endpoints would already depend on the prefix size.
