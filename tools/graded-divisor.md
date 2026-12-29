---
name: Cancelling a Laurent factor with a unit leading part
does: A grading makes one factor cancellable modulo a homogeneous divisor without factorization or primality.
use_when: Two Laurent expressions have competing denominators and the coefficient ring may lack unique factorization.
kind: algebraic
field: Cluster algebras
status: proved
checked: Codex proved the homogeneous ideal version and checked the generic lift specialization restriction
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fomin-zelevinsky-laurent-finite-type.html §4, EO 1.1, 1.4, 1.7 and 1.11
found: 2026-12-28
---

## Statement

CITED. EO 1.11 supplies the homogeneous divisibility step of the Laurent induction.

CHECKED (general version). Let $R$ be a commutative ring graded by a totally ordered abelian group with translation-invariant order, each element having finite support. Let $I$ be a homogeneous ideal and $b$ have highest homogeneous part $u$ whose image acts injectively on $R/I$, for instance a unit. Then $bc\in I$ implies $c\in I$. In particular $a\mid bc$ implies $a\mid c$ for a homogeneous $a$ and unit top part of $b$.

In a Laurent ring choose a weight orthogonal to differences of exponents of $a$ but exposing one exponent of $b$ with unit coefficient. That monomial is invertible, so this gives a direct test.

## Why it works

CHECKED. If $c$ survives in the graded quotient, take its highest surviving component. Its product with $u$ survives and all competing terms have smaller degree. This contradicts $bc=0$ there.

PROVED. The paper first adjoins one frozen direction per exchangeable label to ensure column independence. The three mutations $i,j,i$ supply a coprimality comparison. Specializing frozen variables to one works after the Laurent conclusion, by tracking the exchange identities along the path.

## Limits

The grading matters. In $\mathbb Z[x^{\pm1}]$, $x-1$ divides $(x-1)\cdot1$ despite the unit leading term $x$, because the divisor is not homogeneous in that grading. Specialization need not preserve coprimality. I did not check the three-mutation identities or quantum pair-algebra proof.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct spectral use. For exact symbolic cancellation in a character recurrence, solve the weight equalities and strict inequalities before assuming a denominator cancels. No exposed unit term means this certificate is unavailable.
