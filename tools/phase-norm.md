---
name: Phase alignment against a unit resultant
does: Rules out a coefficient sign confined to a single residue class.
use_when: A proposed support pattern forces all conjugate evaluations to lie in the same strict half-plane after rotation.
kind: rigidity
field: Polynomial arithmetic
status: proved
checked: CHECKED by Codex, both strict thresholds by hand
source: https://arxiv.org/pdf/2612.32894v1#page=5 (Identity (1.3) and §3, pp. 4–7)
found: 2026-12-22
---

## Statement

PROVED in the cyclotomic setting. CHECKED abstraction of the argument. Let $p$ be an odd prime, $\zeta=e^{2\pi i/p}$, $F=\sum c_jX^j$ a real polynomial with $F(1)=1$ and $\prod_{k=1}^{p-1}|F(\zeta^k)|=1$.

1. If all positive terms lie at indices $r\bmod p$, so must every negative term.
2. If all negative terms lie at $r\bmod p$ and no positive term does, then $B=\sum_{c_j<0}|c_j|\le\cot^2(\pi/p)$.

## Why it works

CHECKED. Rotate each evaluation by $\zeta^{-kr}$. In case 1 an off-class negative term makes its real part strictly greater than one. In case 2 the real part is at most $(B+1)\cos(2\pi/p)-B$, strictly below $-1$ above the threshold. Both strict alternatives contradict the product. The paper obtains the product by permuting nonzero residues in a Möbius expansion and pins down the proposed progression from low coefficients and reciprocity.

## Limits

Primality keeps an off-class exponent off-class under every tested rotation. The second test needs actual exclusion of positive terms in that class. I did not check all later classifications.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The SU(2) centre has order two and no unit resultant identity for the partition functions is supplied.
