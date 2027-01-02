---
name: Integer moments for simplex coordinate integrals
does: Reduces a symmetric Krylov lower bound to an integer recurrence on partitions.
use_when: A variational test integrates one coordinate at a time over a simplex.
kind: computation-to-proof
field: Analytic number theory
status: proved
checked: Codex checked the divided-power transitions and the first two nonconstant moments symbolically.
source: https://github.com/Javilop/erdos-950-prime-distances/blob/43143612c6c296f74a14788bbe28b7e7e454c0e2/paper.pdf p. 5, certificate in §4
found: 2026-12-26
---

## Statement

**PROVED** On \(\{t_i\ge0,\ \sum_{i=1}^k t_i\le1\}\) with Lebesgue measure, \(k\ge1\), let \(t_0=1-\sum t_i\) and \(L=\sum_{i=1}^k L_i\), where \(L_i\) integrates coordinate \(i\) from 0 to \(t_0+t_i\) with the others fixed. Start with weight one on the empty partition. At step \(j\) pad each partition to \(k\) ordinary exponents with zeros. Remove one exponent in all ways, multiplying by its multiplicity when grouping equal choices. If the remaining sum is \(s\), restore each integer from 0 to \(j+1-s\) once, discard zeros, sort and add weights. Total weight \(w_j\) before the step is \((k+j)!\langle1,L^j1\rangle\).

For real finitely supported \(z\), put \(m_j=w_j/(k+j)!\). When \(\sum z_i z_jm_{i+j}>0\), the supremum of the Rayleigh quotient of \(L\) is at least
\[
 \frac{\sum_{i,j}z_i z_jm_{i+j+1}}{\sum_{i,j}z_i z_jm_{i+j}} .
\]

## Why it works

**CHECKED** Each divided monomial \(\prod_{i=0}^k t_i^{a_i}/a_i!\) of degree \(j\) integrates to \(1/(k+j)!\). The beta integral replaces factors 0 and \(i\) by \((t_0+t_i)^{a_0+a_i+1}/(a_0+a_i+1)!\). Every divided split has coefficient one. Thus \(w_1=2k,\ w_2=k(5k+1)\). Self-adjointness by Fubini gives the quotient for \(\sum z_i L^i1\).

## Limits

The slack variable is distinguished. The transition uses total orbit weight. A finite trial gives only a lower bound. I did not replay the 25-coefficient certificate.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED potential falsifier for a proposed Rayleigh upper bound only if an exact invariant simplex sector exists. Untested. First check whether acting on a symmetric trial preserves the sector and removes the vacuum. A single large quotient would refute contraction there.
- Bounded prime gaps (2026-12-26) — PROVED use in §4 for the Maynard simplex constant.
