---
name: A polynomial divisor that determines both inputs
does: Force divisibility over a localization to recover a parameter and a prime exactly.
use_when: An existential encoding may introduce extra divisors or denominators supported on a fixed set.
kind: rigidity
field: Diophantine equations
status: proved
checked: CHECKED by hand the valuation cases, factor-of-three loss and final size gap. Lean checked the finite arithmetic inputs.
source: https://hexagonmath.org/2612.08131v1 §2, A divisor condition with a polynomial parameter
found: 2026-12-26
---

## Statement

PROVED. Put \(d=1489,\ S=\{2,3,5,2857\},\ R=\mathbb Z[S^{-1}],\ C_j=1028520j+399980\) and \(P(j,x)=x(d(x^2+C_j)^2-1)\). For \(e,k\ge0\) integers, \(r>100(C_k+1)^2\) prime in \(7+d\mathbb Z\), and \(l\in7+dR\),
\[
 P(e,l)\mid P(k,r)\text{ in }R\quad\Longleftrightarrow\quad (e,l)=(k,r).
\]

## Why it works

Write \(l=a/b\) reduced with \(b>0\), \(B=d(r^2+C_k)^2-1,\ B'=d(a^2+C_e b^2)^2-b^4\). PROVED in the source by residue tests, \(-1\) and the primes of \(S\) are squares modulo the prime \(d\), while 7 is not. Every odd prime in \(B\) is a square modulo \(d\) by reciprocity. Hence the nonsquare \(a\) must absorb \(r\).

CHECKED. Neither 5 nor 2857 divides \(B'\) since \(C_e\) vanishes there and \(d\) is a non-fourth-power there (source residue tests). The 2-order is three for two odd arguments and zero otherwise. Modulo 3 both units give \(B'\ne0\), and \(3\mid a\) gives order one by reduction mod 9. So the \(S\)-part is at most 24, exactly 8 for \(B\). Cancel \(r\) to get \(da^4\le B'\le3B<6dr^4\). Thus \(|a|=r\), eliminating the factor three. Now \(B/2<B'\le B\) and \(B'/B\) is the ratio of a divisor of \(B/8\) to \(B/8\), times 1 or \(1/8\). Hence equality. Expanding yields \(C_e b^2\le C_k+C_k^2/(2r^2)<C_k+1\), so \(C_e b^2\le C_k\). But \(b^4-1=d(C_e b^2-C_k)(2r^2+C_e b^2+C_k)\), forcing \(b=1,e=k\). The residue fixes the sign.

CHECKED by the Lean kernel in [Residues.lean](../work/2026-12-26/b10/Residues.lean) with output. Trial divisions through 38 and 53, the five square tests and the nonsquare test modulo 1489, the 714th power modulo 2857 and the four congruences of $C_e$ are certified. The use of reciprocity and the divisibility argument remain hand checks.

## Limits

This uses a special list of inverted primes. Enlarging it can lose the distinguished prime or the size gap. The bound on \(C_e b^2\) uses \(dC_e^2-1>0\). No claim about arbitrary localizations or the full undecidability reduction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. There is no matching exact divisibility constraint on transfer eigenvalues.
