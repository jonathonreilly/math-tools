---
name: One precision budget for many exact equality tests
does: Replace products of long binary equalities in a signed count by local tests with bounded total precision and recover the integer by rounding.
use_when: There is a bound on total coefficient mass but paying its logarithm at each comparison is too costly.
kind: computation-to-proof
field: Exact counting
status: proved
checked: CHECKED by Codex via the polynomial root bound and a tilted absolute sum over complete grades.
source: https://arxiv.org/pdf/2612.36006v1 §3.2, p. 7
found: 2026-12-26
---

## Statement

PROVED. Take a finite signed sum of products of at most $M$ indicators of equality of pairs of equal-length binary words. Suppose the sum of absolute coefficients is at most $2^H$, with $M,H$ nonnegative integers. Omit empty tests. For a pair of length $w$ set $A_0=0$, $A_w$ equal to the exact indicator. At $0<r<w$ put $b=r+\lceil\log_2(2w)\rceil$, interpret the words as binary polynomial coefficients, and use
$$A_r=2^{-b}\sum_{t,z\in\mathbb F_{2^b}}[f(t)=z][g(t)=z].$$
Expand each test into differences $A_r-A_{r-1}$ for $1\le r\le w$. Keep all choices with total $r$ at most $R=2(H+4M+4)$. The absolute error is at most $1/16$, so one nearest-integer operation recovers an integral answer. Each product uses $O(R+\sum\log_2(2w))$ bits of test parameters per choice and at most this order of binary denominator exponent.

## Why it works

CHECKED. Equal words give $A_r=1$ for positive grades. Otherwise the root bound gives $A_r\le2^{-r}$ at intermediate grades. Thus each difference has modulus at most $4\,2^{-r}$ including endpoints. Tilt the discarded terms by $2^{(\sum r-R)/2}$. Their total after summing each entire grade is at most
$$2^{H-R/2}(4/(\sqrt2-1))^M\le 1/16.$$
The exact endpoint uses a common guessed word of length $w=r$. The other summands use two field elements shared by the two sides.

## Limits

ARGUED. Cancellation **within** each difference is essential. The absolute values of all ungrouped guesses need not be small. This controls encoding and truncation, not the cost of summing the retained tests. I did not verify the complete network runtime. The library's robust-product uses a single polynomial approximation per input, with different access assumptions.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, untested for finite representation cutoffs. Split equality of boundary labels between adjacent tensors. Reject if the required coefficient mass grows exponentially in the fine boundary volume, or there is no rigorous truncation and rounding margin.
- **Permanent computation** — ARGUED, open for general subexponential exact counting. Test whether the budget remains sublinear after encoding injectivity and bounding signed mass.
