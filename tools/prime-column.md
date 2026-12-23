---
name: Simultaneous divisibility by prime-specific column bases
does: Accumulate high local multiplicities without increasing a global determinant's degree.
use_when: Different moduli allow different elimination orders on one nonzero evaluation matrix.
kind: counting
field: Analytic number theory
status: proved
checked: none
source: [M24:248–305](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex#L248-L305), [Methods L158–162](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L158-L162)
found: 2026-12-19
---

## Statement

For an integer $M\ge1$ and $M+1$ distinct integers in $[0,H]$ and $d=\binom{M+1}2$, $\sum_{p\le M}\sum_{j=0}^M\lfloor j/p\rfloor\log p\le d\log H$, summing primes.

## Why it works

At prime $p$ replace column $x^j$ by $(x^p-x)^{\lfloor j/p\rfloor}x^{j\bmod p}$. This monic triangular change preserves the Vandermonde. Bound the same nonzero determinant above by $H^d$.

## Limits

One determinant per prime loses the common upper bound. Powering increases the degree. The deeper excess amplification also needs a nonvanishing witness for the extra digits.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for a dilation-only pressure attack. Constant positive pressure $P$ gives defect $15P/8$ but vanishing zero-mean differences. Keep independent degree marks for subtractions.
