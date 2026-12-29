---
name: "Coding allowed primes by recursive punctures"
does: "Make a decidable list of inverted linear factors encode a computably enumerable support predicate."
use_when: "One may vary poles but must keep the field of constants and detect all prime powers of the input."
kind: logic
field: "Diophantine equations"
status: proved
checked: "CHECKED by Codex. Checked colliding reductions, the constant-unit alternative and the rational case."
source: "https://hexagonmath.org/2612.07420v1 §4, theorem on a quadratic equation with infinitely many denominators"
found: 2026-12-28
---

## Statement

**PROVED.** Let \(\mathcal P\) be any computably enumerable set of primes \(>3\). Effectively enumerate all positive integers supported on \(\mathcal P\), including 1, with infinite repetition, as \(a_k,\ k\ge1\). Put \(b_k=3^k a_k,\ f_k=2+b_kT\). For any number field \(K\) let \(R=\mathcal O_K[T,1/f_k:k\ge1]\). The pole set is recursive and \(R\cap K=\mathcal O_K\). For positive integer \(m\), \((2+mx)y=1\) is soluble in \(R\) iff either all primes of \(m\) belong to \(\mathcal P\cup\{3\}\) or a unit of \(\mathcal O_K\) is 2 modulo \(m\mathcal O_K\).

## Why it works

**CHECKED.** A pole \(-2/b_k\) reveals \(k\) by its denominator's 3-adic valuation. Local content is unchanged by the primitive factors, so each unit has form \(\gamma\prod f_k^{n_k}\) with finite exponent support and integral constant unit \(\gamma\). An even modulus fails. At a forbidden odd prime each reduced factor still has degree one. Equality of the reduced unit with 2 forces \(\sum n_k=0\) by comparing degrees before cancellation, even if roots coincide. Evaluate at zero upstairs. The unit maps to \(\gamma\) and \(m\mathcal O_K[1/2]\cap\mathcal O_K=m\mathcal O_K\). Conversely take a constant witness or a \(k\) with \(m\mid b_k\) and use \(x=b_k T/m,\ y=1/f_k\).

## Limits

The second alternative forces \(m\mid 2^{[K:\mathbb Q]}\pm1\) by norms. Over \(\mathbb Q\) it adds only cases already covered. The infinite localization matters. I did not audit the later undecidability reductions.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No use seen for Wilson integrals.

- **Hilbert's tenth problem for subrings of the rationals (2026-12-28)** A test of what an analogous construction must replace. Distinct polynomial degrees are lost on specializing \(T\) to a number.
