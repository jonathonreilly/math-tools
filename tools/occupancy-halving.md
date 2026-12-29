---
name: Dyadic splitting of phase multiplicities
does: Produces every top-level arity from one symmetric intersection formula by controlling binary carries.
use_when: A phase exponent is a multinomial coefficient times a fixed odd unit.
kind: construction
field: Quantum error correction
status: proved
checked: CHECKED here by the factorial valuation and an explicit split
source: https://arxiv.org/pdf/2612.41411v1 §V.D.2–4, pp. 34–36, equations (123)–(128)
found: 2026-12-26
---

## Statement

PROVED arithmetic part. Suppose \(n=2^k\) and for each ordered positive composition \(\alpha\) of \(n\) into \(r\) parts one can apply a phase of \(2\pi c_\alpha n!/(2^{k+1}\prod_j\alpha_j!)\) conditional on all \(r\) bits being 1, with \(c_\alpha\) odd. The number of surviving denominator bits is
\[
 j=\max(0,k+2-\textstyle\sum_i s_2(\alpha_i)),
\]
where \(s_2\) counts ones. For \(1\le r\le k+1\), repeatedly halving a nonsingleton power of two gives \(j=k+2-r\). Odd repetitions recover the primitive angle \(2\pi/2^j\).

## Why it works

CHECKED. Counting multiples of \(2^a\) in \(m!\) gives \(v_2(m!)=m-s_2(m)\). A power split into equal halves raises the digit sum by precisely one, the minimum cost along these all-power compositions. Each part contributes at least one, so this realizes the largest denominator for each arity. At \(n=4\), the split \(2+2\) has coefficient 6 while \(3+1\) has 4 and loses another bit. Invert the odd factor modulo the surviving denominator.

## Limits

ARGUED. Splitting a general part can cost zero. The method needs addressable cycles and phase control for the selected compositions. It supplies no code distance by itself. I did not verify all the topology realizing the formula.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Parity of a multiplicity cannot control a positive transfer trace.
