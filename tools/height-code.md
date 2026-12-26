---
name: Recovering a variable radix by cyclotomic separation
does: Compress a tuple of bounded-degree S-integers to one polynomial value whose square still separates tuples.
use_when: A digit expansion would work except that the base depends on the hidden tuple.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: CHECKED by hand the local height comparison, degree loss and first differing digit. Multiplier existence is cited.
source: https://hexagonmath.org/2612.08128v1 §2, Recovering a tuple from one polynomial | https://hexagonmath.org/2612.08130v1 §2, An equation using two ordinates
found: 2026-12-26
---

## Statement

PROVED with a CITED multiplier construction. Let \(n,b\ge1\), \(S\) a finite set of rational primes. Allow any tuple in \(\mathcal O_L[S^{-1}]^n\) for a common number field per tuple of degree at most \(b\), inside a fixed algebraic closure. Use absolute logarithmic height \(h\) and \(\mu_S(x)=\sum_{v\nmid S,\ v\text{ finite}} w_v\log^+(1/|x|_v)\) with normalized local degree weights. Given an integer polynomial \(M\ne0\) at all tuples with \(\mu_S(M)>4(1+\sum h(z_i))\), put
\[
 B=b^2,\quad l=1+|S|,\quad C=4(n+1)^2,\quad
 J=1+q_1q_2\left(M^a+\sum_{i=1}^n z_iM^{i-1}\right)
\]
for distinct odd primes \(q_i\notin S\). Choose \(a>4l(BC+1)\) supported on primes outside \(S\) exceeding \(B+1\) with \(\varphi(a)<a/(16Bl)\). Then \(J^2\) is injective, in particular membership in a subfield forces all digits into that subfield.

## Why it works

CHECKED. Reduction at \(q_1\) fixes the sign. Compare tuples in a compositum of degree at most \(B\), and take \(H=h(M)\ge h(M')\). The difference of the two digit sums has height at most \(CH\) by subadditivity. A place over infinity or \(S\) has \(\log|M|_v\ge H/l\). Thus \(u=M'/M\) satisfies \(|1-u^a|_v<e^{-aH/(2l)}\). One root \(\zeta\) of unity is within four times this distance by the local logarithm at infinity or distinct reductions at a finite place. A nonzero difference has absolute value at least \(e^{-3B\varphi(a)H}\) by the product formula, impossible. A nontrivial \(\zeta\) would supply a prime-order root of degree above \(B\). Now \(M=M'\), and the first different digit is divisible outside \(S\) by \(M\), contradicting its height.

## Limits

The encoder can be enormous. The totient ratio can be forced down by multiplying distinct allowed primes. This needs a fixed degree bound and finitely many permitted denominator primes. The paper imports its effective construction of the dominating multiplier.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Real-valued coefficients lack the arithmetic separation.
- Hilbert’s tenth problem over the rationals · ARGUED. The test fails as stated when every prime is inverted, since the separating mass is zero.
