---
name: Certifying simultaneous modular ranks by primitive row solves
does: Checks full column rank in many characteristics from one integer determinant and a few exact linear solves.
use_when: A large rectangular integer matrix has only a few more rows than columns.
kind: computation-to-proof
field: Exact linear algebra
status: proved
checked: Codex checked the primitive divisor argument and the limitation for multiple added rows
source: https://arxiv.org/pdf/2612.36937v1 §14, Lemma 14.1 and (27), pp. 28–29
found: 2026-12-28
---

## Statement

PROVED. Let \(B\in\mathbb Z^{a\times a}\) have determinant \(D\ne0\). For an extra integer row \(v\), solve \(B^T z=\delta v^T\) with integral \(z\), positive integral \(\delta\) and \(\gcd(\delta,z_1,\ldots,z_a)=1\). Then \(\delta\mid D\), and the gcd of maximal minors of the augmented matrix is \(|D|/\delta\). For several rows solve separately. Outside primes dividing \(\gcd(|D|,|D|/\delta_1,\ldots,|D|/\delta_s)\), the full matrix has column rank \(a\).

## Why it works

CHECKED. If \(D_i\) replaces row \(i\) by \(v\), then \(\delta D_i=D z_i\). Primitivity implies divisibility by taking an integer linear combination with \(D\delta\). After factoring \(D/\delta\) the remaining list is primitive. For many rows these minors are a subset of all maximal ones. Strip allowed small primes by repeated division to certify every larger characteristic at once.

## Limits

The multirow test is sufficient only. Appending both identity rows to \(2I_2\) restores rank at 2 although each single-row family still fails there. A verified solve does not verify the determinant. I did not run the rank or sieve computations of §§14–15.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use. A finite exact basis calculation could benefit, but modular rank is insensitive to conditioning and supplies no uniform gap.
