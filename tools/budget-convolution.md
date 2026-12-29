---
name: One monotone convolution for exact tuples and a slack coordinate
does: Pack a max-plus update with exact vector addition, one budget inequality and price-adjusted integer scores into a bounded monotone convolution.
use_when: A long slack direction would otherwise require a full score-width block at every lattice point.
kind: computation-to-proof
field: Combinatorial optimization
status: proved
checked: CHECKED by Codex by deriving the carry guards and exact decoder including negative scores
source: https://hexagonmath.org/2612.07144v1 §4, cost-of-one-color lemma, integer scores and block placement
found: 2026-12-26
---

## Statement

PROVED. Take two finite lists of triples \((z,b,a)\) with integer tuple \(0\le z_i\le U_i\), integral budget \(|b|\le B\) and integer score \(a\). Seek at each target \(z\) in the sum box and \(|b|\le B\) the largest \(a_1+a_2\) with \(z_1+z_2=z,\ b_1+b_2\le b\), or infeasibility. Let linear price \(\ell\) and fixed offsets \(h_1,h_2\) give encoded integers \(u_j=\lfloor 2(a_j+\ell(z_j)-h_j)\rfloor\) of magnitude at most \(L/8\), \(L\) a positive multiple of eight with \(L>3B\). Then one max-plus convolution of two nondecreasing integer arrays of length \(L\prod_i(2U_i+1)\), each of range strictly less than its length, gives all values.

## Why it works

CHECKED. Use radix \(2U_i+1\) in digit \(i\). In block \(s\) for the encoded tuple, place values at offset \(b+B\), taking maxima, then prefix maxima. Empty prefixes get \(-L/2\). Add \(sL\) throughout the block, subtract each array's first value globally and restore the shifts after convolution. Since the unshifted range is at most \(5L/8\), monotonicity and the range bound follow.

Read index \(sL+2B+b\), subtract \(sL\). A carry between blocks gives at most \(-3L/4\). A dummy with no carry gives at most \(-3L/8\). Genuine values are at least \(-L/4\). Prefixes permit exactly the unused budget. From the true maximum subtract \(\lfloor 2(\ell(z)-h_1-h_2)\rfloor\), divide by two and take the ceiling. Each pair differs from twice its score by zero or minus one after subtraction. This preserves the order of distinct integer totals.

PROVED application. For a lattice direction \(\omega_j>0\) in coordinate \(j\), write \(x=b\omega+z\) by \(b=\lfloor x_j/\omega_j\rfloor\). Include the right entry also as \((b+1,z-\omega)\) to absorb a single residue carry. This is sound when leaving a nonnegative multiple of \(\omega\) unused is permitted. Translate tuple boxes before encoding, compensating the price offsets.

## Limits

ARGUED. For exact resource equality without a slack direction the prefix trick can create infeasible winners. Use exact rational floors. The full running time also needs bounded score windows, flip separations and a direction of sufficient length. I did not reprove the CITED transfer machinery or audit the global complexity claim.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use for the partition function. Max-plus discards multiplicity.
- Fine-grained complexity of bounded knapsack (2026-12-26) — useful for transferring an improved bounded monotone convolution exponent. The reduction supplies no faster convolution algorithm by itself.
