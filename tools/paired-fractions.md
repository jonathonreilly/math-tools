---
name: Pairing simple fractions to isolate one Lambert series
does: Construct a positive integer linear form tending to zero by making every off-diagonal kernel telescope.
use_when: A shifted geometric sum has double poles on the diagonal and finite differences off it.
kind: algebraic
field: Irrationality
status: proved
checked: CHECKED the pole coefficients, cancellation of powers of the base and strict final exponent by hand. No Lean archive replay.
source: https://hexagonmath.org/2612.08113v1 p. 1, sole proof
found: 2026-12-26
---

## Statement

PROVED. For integers \(b\ge2,n\ge1\) set \(P_m=\prod_{r=1}^m(b^r-1),\ Q(x)=\prod_{j=0}^n(b^jx-1),\ Z=\sum_{k\ge1}b^k/(b^k-1)^2\). Then
\[
 L=b^{n(n-1)/2}P_n^3\sum_{k\ge1}
 \frac{b^k\prod_{r=1}^n(b^k-b^r)}{Q(b^k)^2}
 \in\mathbb Z Z+\mathbb Z,\qquad 0<L<8b^{-2n-1}.
\]
Thus \(Z=\sum_{m\ge1}\sigma(m)b^{-m}\) is irrational.

## Why it works

CHECKED. Expand \(\prod_r(x-b^r)/Q(x)\) and \(P_n/Q(x)\) separately against \(1/(b^ix-1)\). Evaluating after removing the pole gives coefficients
\[
 (-1)^{n-i} b^{i(i+1)/2-ni}\binom{n+i}{i}_b\binom{n}{i}_b,\quad
 (-1)^i b^{i(i+1)/2}\binom{n}{i}_b
\]
where \(\binom{m}{i}_b=P_m/(P_iP_{m-i})\) is integral by the Gaussian Pascal recurrence. Multiply, weight by \(x\) and sum. On the diagonal one gets \(b^{-i}\) times \(Z\) minus its initial terms inside the same factor. For \(i<j\) the kernel is \(\sum_{\ell=i+1}^j (b^\ell-1)^{-1}/(b^j-b^i)\). The second coefficient pays for \(b^{\min(i,j)}\) in either ordering. Two copies of \(P_n\) clear the remaining factors. The first coefficient costs at most \(b^{n(n-1)/2}\).

The first \(n\) summands vanish. Since \(P_n/Q(x)\le2/x^{n+1}\) at the remaining arguments, the sum times \(P_n^2\) is at most \(8b^{-(n+1)^2}\). The last clearing costs strictly less than \(b^{n^2}\).

## Limits

The head zeros must outrun all clearing costs. Higher pole multiplicities can leave extra independent series. This argument gives irrationality and does not by itself prove transcendence.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A single geometric progression and arithmetic denominator control are absent.
- Irrationality of higher Lambert values · ARGUED. First check whether mixed poles telescope to rational tails or introduce additional unknown constants.
