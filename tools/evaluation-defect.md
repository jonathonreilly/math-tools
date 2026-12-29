---
name: Isolating a dependent core before polynomial interpolation
does: Trade low-degree rank deficiency for higher-degree separators on every remaining point.
use_when: Some evaluations are already fixed and interpolation fails on an unknown exceptional subset.
kind: algebraic
field: Algebraic graph theory
status: proved
checked: CHECKED by Codex on the conditional rank inequality, quotient degree cost and disjoint bases
source: https://hexagonmath.org/2612.07457v1 §4, interpolation within a placement and separator lemma
found: 2026-12-28
---

## Statement

PROVED. For finite distinct points in affine space over any field let $v_j(x)$ list all monomials of total degree at most $j$ evaluated at $x$, and let $\rho_j(Y\mid C)$ be their rank on $Y$ modulo the span of those on $C$. Write $\rho_j(Y)$ if $C$ is empty. Fix positive integers $h,j$. If every $Y\subseteq H$ has $|Y|\le h\rho_j(Y)$, the vectors $v_{(2h-1)j}$ on $H$ are independent.

More generally for disjoint finite $B,C$ choose any $S\subseteq B$ maximizing $|S|-h\rho_j(S\mid C)$. Then the evaluations on $B\setminus S$ at degree $2hj$ are independent modulo those on $C\cup S$. For empty $C$, $S$ contains $h$ pairwise disjoint bases of its degree-$j$ span.

## Why it works

CITED matroid partition, also proved by independent representatives in the paper. With rank $\rho$ one can cover all but $\max_Y(|Y|-h\rho(Y))$ elements by $h$ disjoint independent sets.

CHECKED. For $p\in H$, take ranks modulo $v_j(p)$. Each nonempty $Y\subseteq H\setminus\{p\}$ has quotient rank $u\ge1$ by the constant and linear coordinates. Then $|Y|\le h(u+1)-1\le(2h-1)u$. Partition into $2h-1$ independent sets in this quotient. On each set one degree-$j$ polynomial can vanish while taking value one at $p$. Multiply them to separate $p$.

Maximality against $S\cup Y$ gives $|Y|\le h\rho_j(Y\mid C\cup S)$ outside $S$. Use the previous argument there, then multiply by one more degree-$j$ factor vanishing on $C\cup S$, available by the singleton inequality. For empty $C$, apply the deficiency formula inside $S$. It covers exactly $h\rho_j(S)$ elements, so each independent set attains full rank.

## Limits

The exceptional set is chosen by a global maximum. A greedy choice can leave a deficient subset. The argument supplies no bound on the field size needed for a separate random construction and no conditioning estimate for numerical interpolation. I did not check the later dimension count for all placements.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. In a finite orbit truncation this can isolate dependence among proposed test evaluations. Start by checking whether invariant coordinates even separate the orbits. Rank alone gives no lower bound on the Gram eigenvalues as the cutoff changes.
- Zarankiewicz problem (2026-12-28) — ARGUED, candidate for separating free vertices from exceptional configurations in random polynomial incidence constructions. Test conditional rank on common-neighbor patterns before counting them.
