---
name: Parity lists from a normalized product form
does: Decodes bounded-rank binary product forms into bounded odd lists commuting with every leaf projection.
use_when: Ordinary supports can shrink unpredictably under projection but the diagonal entries are additive modulo two.
kind: algebraic
field: Hardness of approximation
status: proved
checked: Codex checked diagonal extraction and obtained the linear value loss by counting every right answer
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §7.1, odd-list projection and extraction, §8.1, source value choice
found: 2026-12-26
---

## Statement

**PROVED.** Let $H$ be a binary vector space of functions on a finite domain containing a partition of unity by disjoint nonempty indicators $e_a$. Let $H^2$ denote the span of pointwise products. For $z:(H^2)\to\mathbb F_2$ linear with $z(1)=1$ and $F(x,y)=z(xy)$ of rank at most $s$, $s\ge1$, the set $L=\{a:F(e_a,e_a)=1\}$ has odd size at most $s$. If the other form is its restriction to a space containing $e'_b=\sum_{\pi(a)=b}e_a$, that diagonal support is
\[
 \pi_{\rm odd}(L)=\{b:|L\cap\pi^{-1}(b)|\text{ is odd}\}.
\]
This gives a total projection on nonempty odd lists of size at most $s$. In a finite weighted two-player projection game $G$ (edge maps left answers to right answers, value the best accepted edge mass under local answer tables), replacing all alphabets and maps this way gives $\operatorname{val}(G_{\rm odd,s})\le s^2\operatorname{val}(G)$.

**CHECKED** strengthening for exactly these games. One has $\operatorname{val}(G_{\rm odd,s})\le s\operatorname{val}(G)$.

## Why it works

The restricted Gram matrix is diagonal by disjointness, and its trace in $\mathbb F_2$ is $z(1)$. Grouping indicators gives parity pushforward and at most one surviving right element per contributing left element.

**CHECKED.** Fix any list labeling and independently draw one uniform answer per vertex from its list. On a satisfied edge with lists $L,R$, every $b\in R$ has at least one witness in $L$. Thus there are at least $|R|$ accepting pairs out of $|L||R|$, giving probability at least $1/|L|\ge1/s$. Sum over the original edge weights and average over deterministic tables. The paper counts one pair per edge. This permits the weaker source requirement $\operatorname{val}(G)<1/(2s)$ in the repetition step.

## Limits

Use disjoint indicator products, normalization and the rank of the **full** form. The discrete bound alone supplies no full-rank guarantee. Ordinary images can have even size, losing totality on odd lists. The linear improvement does not assert sharpness.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use identified. The parity of binary supports gives no estimate on the trace weights of either center sector.
- Unique Games Conjecture (2026-12-26) — ARGUED, untested. If the original constraints are permutations, odd-list constraints are permutations too. Check collisions of pushforwards first for a proposed extension to two-to-one maps. Singleton lists already detect every collision.
