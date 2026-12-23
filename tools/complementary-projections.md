---
name: Simultaneous projection collapse from complementary divisors
does: Converts many nearby complementary factorizations into a graph with small projections at every prescribed integer slope.
use_when: Factors have small relative spread and are coprime within pairs.
kind: construction
field: Additive number theory
status: proved
checked: CHECKED finite collision bound and projection sizes by hand.
source: https://hexagonmath.org/2612.05746v1 §4, projection lemma
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED finite form. Let $h\ge1$ be integral and take $m\ge2$ distinct factorizations $P_i W_i=R$ into coprime positive integers. Write $p=\min P_i\le w=\min W_i$, $D=h(\max P_i-p)$, and assume $2mD<p$ and $h(\max W_i-w)\le w$. There is a graph $f:A\to[0,4R)\cap\mathbb Z$ with $A$ in the same interval, $|A|\ge(1-2mD/p)mDw$ and $|\{f(a)+ja:a\in A\}|\le4Dw$ simultaneously for $0\le j\le h$ integral.

## Why it works

CHECKED. For $0\le x<D,0\le y<w$ and a common random integer $0\le\tau<p$, use
$$G=W_i x+P_i(y+\tau),\quad F=x(y+\tau),\quad F+jG=(x+jP_i)(y+\tau+jW_i)-j^2R.$$
The two factors occupy intervals of at most $2D,2w$ integers. Within a fixed index, $G$ determines $x$ modulo $P_i$ and then $y$. For a competing index $l$, reduction modulo $d=\gcd(P_i,P_l)\le D$ forces $x'$ into one class, at most $1+D/d$ choices. Each gives at most $d$ shifts by reducing modulo $P_l/d$ after division. Delete collisions and average. Set $f(G)=F$.

PROVED supply. For many subsets of $[0,n)$ with matching power sums through degree $r-1$ including cardinality, use products of $n!(B+i)+1$ over a subset and its complement. These factors are pairwise coprime since any common prime divides $n!(i-j)$ and hence $n!$. Taylor expansion of the log for $B\gg n$ cancels the first $r$ terms, leaving log spread $O(n(n/B)^r)$ for $B\ge2n$.

## Limits

ARGUED. Verify both spreads and the collision budget after choosing $B$. I did not verify the paper's delicate spacing estimate for moment prefixes, its asymptotic coefficient or its formal artifacts.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. The factorization needs commuting products with the same exact scalar determinant term.
- Minimal diameter of admissible prime tuples (2026-12-22). PROVED use in §5. Shift a batch of moduli by the same integer so hits in chosen classes use these small projections.
