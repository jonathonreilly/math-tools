---
name: A small obstructing prime for a factorial shift
does: Give a linear cutoff for a shifted factorial to be a square by prescribing one composite Jacobi witness.
use_when: A non-square shift survives reduction at all sufficiently small primes tried so far.
kind: bound
field: Elementary number theory
status: proved
checked: CHECKED by Codex through the composite Jacobi character including both signs of the even squarefree part
source: https://hexagonmath.org/2612.08291v1 §4, odd-prime nonresidue and nonsquare shift cutoff
found: 2026-12-26
---

## Statement

PROVED. For any nonzero nonsquare integer \(A\), there is an odd prime \(p<8|A|\), \(p\nmid A\), with Legendre symbol \((A/p)=-1\). Consequently \(n!+A\ne m^2\) for all integers \(n\ge p,\ m\in\mathbb Z\).

## Why it works

Write \(A=\pm d s^2\) with positive squarefree \(d\), and \(B\) the product of distinct odd primes dividing \(A\). Choose a positive **composite allowed** representative \(N<8B\) by the Chinese remainder theorem. If some odd \(q\mid d\), take \(N=1\bmod8\), a nonresidue modulo \(q\), and \(1\bmod B/q\). Reciprocity gives \((A/N)=-1\). If \(d=2\), take \(N=5\bmod8\) and \(1\bmod B\). If \(d=1\) the sign must be negative, so take \(N=3\bmod4\) and \(1\bmod B\), using modulus \(4B\). Multiplicativity gives a prime divisor with the required sign. Reduce the proposed equality modulo that prime.

## Limits

CHECKED. For \(N=5\bmod8\) the minus-one character is positive and the two character is negative, covering both signs of \(d=2\). Square shifts have no such prime. The CRT controls witness size, without asserting primality of the representative.

## Tried on

- Brocard–Ramanujan (2026-12-26) — The shift \(+1\) fails the premise. Useful for the nonsquare-shift family only.
- Yang–Mills — No use identified.
