---
name: Charging prime powers only to unmatched factors
does: Convert integrality of a ratio of blocks into a lower bound on the width of every scaled alignment.
use_when: An approximate proportionality gives small cross differences, except that exact equalities spoil the prime bound.
kind: bound
field: Elementary number theory
status: proved
checked: CHECKED by Codex — derived the factorial charge and the exceptional match count
source: https://github.com/Javilop/erdos-686-block-ratios/blob/3e0e184585cd446284eeec03cf7506a1f6d9d581/paper.pdf §5 Proposition 1 and (5), p. 7
found: 2026-12-26
---

## Statement

PROVED. Let $P_k(n)=\prod_{i=1}^k(n+i)$, $m\ge n+k$ and $n\ge1$ be integers. Suppose $P_k(n)\mid P_k(m)$. For positive coprime integers $a,b$ let $W=\max_{1\le i,j\le k}|b(m+j)-a(n+i)|$ and $U$ be the indices $i$ with no exact match. Then
$$ |U|\log n\le\log(k!)+\pi(W)\log(n+k). $$
With the polynomial-height exclusion of Theorem 1 this implies, for fixed $\delta>0$, $0<\epsilon<1$, all large $k$, $n\ge k^\delta$ and arbitrary $m$ as above, that $W>(1-\epsilon)k\log k$ for every positive $a,b$, even without coprimality.

## Why it works

CHECKED. Every prime dividing an unmatched term divides an upper term and hence a nonzero difference. For each $p^j\le n+k$ charge $\lfloor k/p^j\rfloor$ hits to $k!$ and one extra to $p$. Summing the latter over $j$ costs at most $\log(n+k)$ per prime up to $W$. Matching pairs have spacings divisible coordinatewise by $(b,a)$.

PROVED. If a sequence violates the final claim, divide by the gcd. Then $A=\max(a,b)\le2W/(k-1)=O(\log k)$, so $m\ll(n+k)\log k$. Theorem 1 forces $\log n/\log k\to\infty$. If $A$ stays bounded and a match exists, $W=O(k)$ and the display forces $|U|=o(k)$, whereas $A\ge2$ forces $|U|\ge(k-1)/2$. If $A$ diverges or no match exists, $|U|\sim k$, impossible by the prime number theorem applied to the upper bound on $W$.

## Limits

ARGUED. The first inequality is elementary. The nearly sharp width requires an independent exclusion at every polynomial height. A single fixed polynomial exponent does not make the factorial negligible. I did not reprove that analytic input.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The proof needs divisibility of individual factors and an exact accounting of exceptional coincidences.
- Erdős 686 (2026-12-26) · PROVED for near proportional starts in the stated sense. Open beyond the width obstruction.
