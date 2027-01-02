---
name: Disjoint transpositions for simultaneous prime prescriptions
does: Realizes all finite factor-colour requests while perturbing every prime subset count by at most one.
use_when: A countable family of dense prime pools is available and marginal densities must survive recolouring.
kind: construction
field: Sieve theory
status: proved
checked: Codex checked the large-factor spacing count and the prefix discrepancy argument.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675.pdf pp. 3–5, Theorem 4 and Lemmas 5–6
found: 2026-12-26
---

## Statement

**PROVED** Let each member \(S\) of a countable family of sets of primes meet \((u,u+u/(\log u)^D]\) for every fixed positive integer \(D\) and all sufficiently large \(u\). Given \(B\ge2\) and nonnegative \(h(x)\to\infty\), there is an involution \(\sigma\) of primes fixing primes through \(B\), moving at most \(h(x)\) primes through each \(x\ge2\), with \(|\sigma(p)-p|\le p/(\log p)^A\) eventually for every fixed \(A>0\). Counts through \(x\) of **any** prime subset and its preimage differ by at most one.

For any finite list of distinct positive rationals \(\lambda_i\), chosen pools \(S_i\), integer \(M\ge1\) and bound \(B'\), arbitrarily large multiples \(t\) of \(M\) make \(1+\lambda_i t\) pairwise coprime squarefree integers \(>1\), every prime factor \(p>B'\) of form \(i\) satisfying \(\sigma(p)\in S_i\).

## Why it works

**PROVED** Clear denominators to get \(1+A_i s\). A banded Brun sieve leaves \(\ge X/\log^C X\) choices \(X\le s<2X\) with all factors above \(X^\delta\), \(\delta>0\) fixed for the request. Exclude squares and pairs of factors spaced by at most \(p/\log^D p,\ D>C+2\). Small pairs cost \(O(X/\log^D X)\) per dyadic band by CRT.

**CHECKED** Above a sufficiently large multiple of \(\sqrt X\), close factors \(p<q\asymp P\) come from different forms \(pu,qv\). The equation \(A_jup-A_ivq=A_j-A_i\) forces \(0<|A_ju-A_iv|\ll X/(P\log^D X)\). Zero would require the common coefficient, at least \(\max(A_i,A_j)\), to divide the smaller nonzero difference. Each \(u\asymp X/P\) thus permits few \(v\), and the gcd of the coefficients divides the fixed difference, giving \(O(1+P^2/X)\) solutions per pair. This gives the same cost. Swap each miscoloured prime with a target in its disjoint right interval. Repeat requests beyond all earlier intervals with increasing \(D\). Only boundedly many factors occur per request, so wait for the full tail of \(h\) to afford the moves. A prefix cuts at most one swap.

## Limits

Availability is stronger than positive density. I did not independently optimize the sieve truncation. The map changes prime membership.

## Tried on

- Erdős 675(ii) (2026-12-26) — PROVED simultaneous recurrence after sparse changes. Preserving an exact fixed prime set is a different constraint.
- Yang–Mills (2026-12-26) — ARGUED no direct use. Reassigning rare plaquette values need not preserve the exact action.
