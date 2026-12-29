---
name: Hide a modular statistic from product tests by paired parity shares
does: Makes all unary product tests insensitive to a bias that a three-state ordered reflection process reads exactly.
use_when: A nonlinear modular constraint survives linear decoding of a nearly parity-unbiased law.
kind: counterexample
field: Complexity theory
status: proved
checked: CHECKED by Codex — Fourier cost and recurrence by hand
source: https://hexagonmath.org/2612.09719v1 §2 and §4, binary section of a ternary subspace
found: 2026-12-28
---

## Statement

PROVED. Let $n\ge1$, $Z$ a random bit string of length $n$ with $|\mathbb E(-1)^{a\cdot Z}|\le\xi$ for all nonzero binary $a$. Set $Z_{n+1}=0$, $Y_i=Z_i\oplus Z_{i+1}$. Using independent fair bits $R_i$ independent of $Z$, output pairs $(R_i,R_i\oplus Y_i)$. Every product of complex unary functions bounded by one in modulus differs in expectation from the uniform $2n$-bit law by at most $\xi$. Nevertheless an ordered three-state permutation program reads $\sum c_i Z_i\bmod 3$ for any ternary coefficients $c_i$.

For example a binary section of a totally isotropic subspace for the ordinary dot product over $\mathbb F_3$ has every pairwise XOR weight divisible by three. The paper proves existence of such sections with exponentially small uniform-law bias for sufficiently large multiples of four.

## Why it works

CHECKED. Write the two factors as $f_0+f_1(-1)^x$ and $g_0+g_1(-1)^x$. The fair share leaves $f_0g_0+f_1g_1(-1)^{Y_i}$. Its Fourier absolute sum is at most one by Parseval and Cauchy–Schwarz. Multiply and use invertibility of the difference transform. Start the program at zero. Each one in pair $i$ applies $v\mapsto-v+\sum_{j\le i}c_j$, zeros do nothing. Later reflections supply sign $(-1)^{Z_{i+1}}$ and $Y_i(-1)^{Z_{i+1}}=Z_i-Z_{i+1}$, so the offsets telescope. The distance property follows by expanding the squared difference over the ternary field.

## Limits

A product of functions on whole pairs is stronger. The 32nd-moment estimate and enumeration of the family were not independently verified. For all coefficients one, uniform acceptance at zero differs from $1/3$ by at most $2^{1-n}/3$ by the roots-of-unity filter.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Failed as a positive implication. This gives a stress test for any inference from products of scalar local tests to an ordered noncommutative line observable. A proof paying only the scalar discrepancy must explain why this three-state example is excluded.
