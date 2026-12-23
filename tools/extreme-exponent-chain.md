---
name: Extreme exponent chains for common divisors
does: Certifies that a family of sparse polynomials has only monomial common divisors.
use_when: Different polynomials expose the same vertex for adjacent choices of direction.
kind: algebraic
field: Algebraic combinatorics and quantum walks
status: proved
checked: Codex checked the no-cancellation argument and a two-polynomial certificate by hand.
source: https://arxiv.org/pdf/2612.33602 §5 Lemmas 5.1–5.3 and Corollary 5.4, §§6–7 pp. 5–8
found: 2026-12-22
---

## Statement

PROVED — Take nonzero rational polynomials in \(r\) variables and injective additive weights \(W_i:\mathbb Z^r\to\Gamma\) into a totally ordered abelian group. Suppose \(W_N=-W_0\). For every consecutive pair there must be **some** polynomial in the family with the same maximizing exponent under both weights. Then every nonzero common divisor is a scalar times a monomial. In a search use integral directions and break ties lexicographically, reversing the tie breaker at the last weight. Strict maximizers need no tie checks on those supports.

## Why it works

For \(f=gh\), the sum of the two maximizing exponents can arise only once, so its coefficient survives. A maximizing decomposition for the second weight must also maximize the first whenever the maxima of \(f\) agree. Hence the top of \(g\) stays fixed along the chain. At the end it is also the bottom.

CHECKED — For \(1+x,1+y\) use directions \((1,1),(-1,1),(-1,-1)\). The first step uses \(1+y\), the second \(1+x\). Break ties as above. This also shows why a common torus zero \((-1,-1)\) can survive.

## Limits

To exclude a zero one needs additional information. A torus point of transcendence degree at least \(r-1\) annihilating the family forces a height-one prime in the rational polynomial ring and hence a nonmonomial factor. Deriving that degree in the cycle application is conditional on Schanuel. For large cycles the paper instead picks a different short-width polynomial for each conjugate and multiplies the bounds on a nonzero algebraic integer. I did not replay the small-cycle certificate list.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Even a coprimality certificate for truncated character polynomials would give no uniform separation of near zeros as the cutoff moves.
- Schanuel’s conjecture (2026-12-22) — A consumer of the conjecture only. The certificate controls algebraic factors independently of the transcendence step.
