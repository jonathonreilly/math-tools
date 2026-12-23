---
name: Sparse divisibility after separating conjugate factors
does: Show that a fixed polynomial relation in a factor derivative and its conjugate differences holds modulo very few primes.
use_when: Different ranks create coincident pole orders at primes of large degree.
kind: counting
field: Function field arithmetic
status: proved
checked: Codex rederived the invertible substitution and both exceptional counts
source: https://hexagonmath.org/2612.05930v1 §5.3, Lemma 5.3, pp. 13–14
found: 2026-12-22
---

## Statement

PROVED. Fix a prime power $q$ of characteristic $p$, an integer $l\ge1$ and nonzero $G\in\mathbb F_{q^l}[\theta,Z_0,\ldots,Z_{l-1}]$. Among degree $N$ monic irreducibles over $\mathbb F_q$, $l\mid N$, only $o(q^N/N)$ have a monic degree $v=N/l$ factor $g$ over $\mathbb F_{q^l}$ dividing
$$
 G(\theta,g',g^{(1)}-g,\ldots,g^{(l-1)}-g),
$$
where the prime denotes ordinary differentiation and $(a)$ raises coefficients to $q^a$.

## Why it works

Write $g=\theta^v+b_0+\sum_{j=1}^{l-1}\eta_j b_j$ in a basis beginning with one, with $b_j\in\mathbb F_q[\theta]$ of degree below $v$. The conjugate differences are an invertible linear change in the $b_{j>0}$ by row subtraction in the Moore determinant. CHECKED. The leading coefficient in $Z_0$ thus vanishes for a fraction $O_G(q^{-v})$ by polynomial root counting. Otherwise at most $\deg_{Z_0}G$ values of $b'_0$ give the zero polynomial. Each derivative has $q^{\lceil v/p\rceil}$ preimages. For fixed other coordinates and derivative the nonzero evaluation has degree $O_G(v)$, so at most $O_G(1)$ distinct irreducible degree-v divisors. This case costs $O_G(q^{N-\lceil v/p\rceil})$. Each such factor determines the original prime.

## Limits

Fix G before increasing N. In Proposition 5.4 the leading pole coefficient becomes a nonzero polynomial because the exponent of the derivative identifies the Frobenius power and the conjugate factors identify the rank. I did not check the separate Frobenius density theorem or every specialization step.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. No direct use seen. A continuous Haar boundary variable has no analogue of the large derivative fibers used here.
