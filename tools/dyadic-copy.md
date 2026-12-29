---
name: A two-term correction for dyadic replication
does: Show a whole row of binary partition valuations repeats after doubling a shifted exponent.
use_when: The leading Frobenius congruence loses one bit of precision but the next correction squares to zero.
kind: algebraic
field: Generating functions
status: proved
checked: CHECKED the base case, induction modulus and functional equation by hand.
source: https://github.com/sarveshkapre/discoveries/blob/8c8e8715d8111c91f8149a639cdd40c64316693c/solves/binary-partition-thresholds/paper.pdf Theorem 3 and its proof, pp. 8–10
found: 2026-12-28
---

## Statement

PROVED. Let $F(z)=\prod_{j\ge0}(1-z^{2^j})^{-1}$ and $m\ge2$ a power of two. For every positive multiple $x$ of $m$,
$F(z)^{2x-1}\equiv (1+(2x-1)z)F(z^2)^{x-1}\pmod{4m}$.
Thus each old coefficient supplies two with the same divisibility by every power of two up to $4m$.

## Why it works

CHECKED. With $D=1-z,\ E=1-z^2$, $D^{2m}=E^m+2mzE^{m-1}\bmod 4m$. At $m=2$ the discrepancy is $8(z^2-z)$. Square and use $8m\mid4m^2$ for the induction. Raise to $x/m$, write $a=2x$ and $A=D+az$. Since $2a=a^2=0$ modulo $4m$, $D^{2x}A=DE^{x-1}A(z^2)$. Hence $G=A F(z^2)^{x-1}$ obeys $D^{2x-1}G=G(z^2)$ with constant 1. Recursion gives uniqueness.

## Limits

CHECKED. With m = 2 and x = 1 the degree-two coefficient already disagrees modulo 8. A nonzero correction matters for residues.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen for Wilson weights.
