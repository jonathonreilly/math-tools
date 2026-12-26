---
name: Weighted greedy evaluation rows for simultaneous Frobenius divisibility
does: Convert several different modular reductions into additive lower bounds on the size of one nonzero determinant.
use_when: Replacing a large power by another coordinate lowers a common monomial order, but the replacement varies with the prime.
kind: algebraic
field: Analytic number theory
status: proved
checked: CHECKED by Codex via exterior products and a count of the retained exponents. The analytic prime bias was not independently established.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/paper.pdf (§§4–5 weighted determinant and prime divisibility) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/build/paper.tex#L445-L662
found: 2026-12-26
---

## Statement

**PROVED** In the algebraic form used here take \(M\) points \((x_i,y_i,z_i)\) in an order \(R\) of a degree-\(d\) number field. Assume monomial evaluations span the field to power \(M\). Greedily take independent rows in increasing weight \(\alpha_1+H(\alpha_2+\alpha_3)\), \(H\ge1\) an integer, ties fixed. Denote the retained exponent set by \(P\), determinant by \(\Delta\). For each prime \(p>H\) for which \(x_i^p\equiv y_i\pmod{pR}\) for all \(i\), or the same with \(z_i\) for all \(i\), put \(E_p=\sum_{\alpha\in P}\lfloor\alpha_1/p\rfloor\). Then
\[
 0\ne\Delta\in p^{E_p}R,\qquad
 \frac1d\log|N(\Delta)|\ge\sum_p E_p\log p .
\]
For the sum use any finite collection of distinct eligible primes.

## Why it works

For a given prime write \(\alpha_1=pk+r\), and replace the first power by \(x_i^r(x_i^p-y_i)^k\), using the applicable coordinate. Every new term other than the old row loses a positive multiple of \(p-H\) in weight. Greediness puts it in the span of prior retained rows. Their wedge is unchanged. New entries are integral multiples of \(p^k\) even though the span comparison used field coefficients. Repeat on the original determinant for each prime.

**CHECKED** With \(M=N^4,\ U=N^{4/3}\), the [projected-box bound](projected-box.md) in the paper gives maximal weight \(96H^{2/3}U\). Each fixed first exponent occurs at most \(Q=\lfloor96H^{-1/3}U+1\rfloor^2\) times. Filling the lowest slots first gives \(\sum\alpha_1\ge M^2/(2Q)-M/2\) while \(\sum(\alpha_2+\alpha_3)\le192MH^{-1/3}U\). Their ratio (second sum over first) is \(O(1/H)\) for large \(N\) at fixed \(H\).

## Limits

The coordinate choice must work on every column at that prime. Ties at \(p=H\) need separate treatment. The floor loses at most \(M\) per prime. In the paper the growth comparison depends on \(\log N=(3/4)\log U\), then a fixed large \(H\), then \(N\) a sufficiently large fixed power of the conductor.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Real Wilson integrals do not supply integral columns with a simultaneous congruence or a lower bound from a nonzero integer norm.
