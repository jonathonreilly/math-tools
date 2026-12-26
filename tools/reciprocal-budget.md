---
name: A denominator threshold from disjoint projective factors
does: List all rational points below a prime budget on a reciprocal graph.
use_when: Outside finitely many resultants each denominator prime can pay for only one factor.
kind: counting
field: Diophantine equations
status: proved
checked: Codex by hand, both cases including primes at infinity
source: https://hexagonmath.org/2612.08144v1 §10 first theorem on the lower bound
found: 2026-12-26
---

## Statement

PROVED. Given $r\ge2$, nonzero $c\in\mathbb Z$, pairwise coprime over $\mathbb Q$ nonconstant $G_i\in\mathbb Z[X]$, there are effectively finitely many rational pairs solving
$$
 V\prod_{i=1}^r G_i(X)=c
$$
for which fewer than $r$ distinct primes divide the union of the reduced denominators of $X,V$.

## Why it works

CHECKED. Write $X=a/d$ reduced with $d>0$, $F_i=d^{e_i}G_i(a/d)$, $e_i=\deg G_i$. Put the primes of $c$, leading coefficients and pairwise resultants in $T$. Outside $T$ a prime can divide just one of $d,F_1,\ldots,F_r$, and then survives in a denominator. If at most $r-2$ entries have such a prime, three are supported on $T$. Over a splitting field choose one linear factor from each, enlarging the place set by fixed coefficients and nonzero minors. Their values are units and the minors give a relation with three unit coefficients. CITED effective unit-equation bounds for $u+v=1$ list the ratios, which determine $[a:d]$.

Otherwise exactly $r-1$ entries use outside primes. No place in $T$ remains in either denominator, so $d$ is prime to $T$. The two supported entries divide $c$ up to sign by $V=c d^{\sum e_i}/\prod F_i$, with $d=1$ if supported. Raise the two entries to common degree and enumerate ratios. Each gives a nonconstant univariate equation by disjoint projective zeros.

## Limits

Count distinct primes across both coordinates. Multiplicity is irrelevant. The proof breaks at $r$, and the paper constructs sharp examples. I did not replay the external unit algorithm or the full prime sieve.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. There is no analogous disjoint divisor budget for plaquette interactions.
