---
name: Parity correction to rectangle convexity
does: Adds an unavoidable integer variance term to a monochromatic rectangle count.
use_when: Balanced pair counts would require too many column pairs to have opposite parity.
kind: counting
field: Extremal combinatorics
status: proved
checked: Codex — checked the quadratic remainder and balanced special case
source: https://hexagonmath.org/2612.08334v1 §4, general parity bound
found: 2026-12-26
---

## Statement

PROVED. Colour an \(a\times b\) array with two colours, \(a\) positive odd, \(b\ge2\). Let \(R\) count monochromatic rectangles on two rows and two columns. Put \(C=\binom b2,\ r=\binom{\lfloor b/2\rfloor}2+\binom{\lceil b/2\rceil}2\). For every positive integer \(m\),
\[
 2R\ge2m(m-1)C+(2m-1)(ar-2mC)+r .
\]
In particular for \(a=b=4m+1\) this gains \(2m^2\) rectangles over the linearized convexity bound.

## Why it works

CHECKED. For each pair of columns let \(u,v\) count their common ones and zeros. The contribution to \(2R\) is \(u(u-1)+v(v-1)\). Expand at \(m\), retaining \((u-m)^2+(v-m)^2\). If the column weights have equal parity then \(u-v\), their weight sum minus \(a\), is odd. The remainder is at least one. Balancing the two parity classes gives at least \(r\) such pairs. Balancing each row separately gives \(\sum(u+v)\ge ar\). For side \(4m+1\), \(r=4m^2\) and the linear correction vanishes.

CHECKED by [finite enumeration](../work/2026-12-26/b02/examples.py). Counting common colours on pairs of rows in all \(376{,}992\) row multisets of width and height five gave minimum two, attaining this bound. See the log.

## Limits

ARGUED. Odd height is essential to that parity implication. The inequality need not be attainable. I did not verify the design existence inputs for sharpness.

## Tried on

- Zarankiewicz-type multiplicity problems (2026-12-26) — ARGUED, untested. Look for a forced residue mismatch before optimizing a real relaxation.
- Yang–Mills (2026-12-26) — ARGUED. No direct use. A parity discrepancy of one can have arbitrarily small weight in a continuous integral.
