---
name: Digit tags forcing irreducibility under reassignment
does: Builds covering moduli whose every coverable subfamily is the whole family.
use_when: A private point only certifies minimality of one assignment.
kind: construction
field: Covering systems
status: proved
checked: Codex checked irreducibility against complete reassignment of residues.
source: https://github.com/jrusakie/erdos-1189/blob/1d0634f03ba9b595323786302f77a6add4ec4b3b/1189.pdf pp. 3–4, §2.1 and pp. 13–14, §10
found: 2026-12-26
---

## Statement

**PROVED** Order the prime-power digits of \(N>1\) increasingly within each prime. At digit \((p,e)\) choose \(p-1\) distinct tags \(p^e d\), with \(d\) dividing the product of the prime labels of earlier digits of other primes, counted with repetitions. Choose \(c\mid N,\ c>1\) distinct from all tags. Start with \(c\) and repeatedly include all tags for all digits present in the current least common multiple. If this reaches all digits of \(N\), the moduli comprising the tags and \(c\) admit a residue cover of the integers and no proper subset does, even with fresh residues.

## Why it works

**CHECKED** Each tag's last digit identifies its group. Assign all nonzero letters at that digit once, setting the other specified digits to zero. The first nonzero digit of any word finds a tag. The zero word is covered by residue zero mod \(c\). Conversely, take a minimal cover inside any coverable subfamily, of period \(N'\) its least common multiple. The strict expansion in [cover-prefix](cover-prefix.md) requires at least \(1+\sum_{p^e\mid N',e\ge1}(p-1)\) boxes, with the sum over primes and positive exponents. Just that many are available at most. Equality requires the centre and every active tag, which propagates by closure.

## Limits

The closure test is sufficient. A late prime may have too few distinct preceding divisors. I did not verify the asymptotic seed supply in §10.

## Tried on

- Erdős 1189 (2026-12-26) — PROVED sharp large-modulus example with \(N=3\cdot2^{k-3}, k\ge5\). Order the first binary digit, ternary digit, then remaining binary digits. Use ternary tags 3 and 6, pure powers of two except the final tag \(N\), and centre \(2^{k-3}\).
- Yang–Mills (2026-12-26) — ARGUED no use for positive real partition functions without saturated digit capacities.
