---
name: Testing a denominator by the resonant Laurent coefficients
does: Read a large prime in a rational integral denominator from the terms whose integration indices are multiples of that prime.
use_when: The endpoint is algebraic and simple-pole logarithms have already been removed.
kind: algebraic
field: Diophantine approximation
status: proved
checked: CHECKED by Codex by reducing both Laurent sums and recomputing the first pole correction
source: https://doi.org/10.5281/zenodo.25656567 archival Main §5.5 Theorem 5.5 pp. 18–19 and v3 companion pp. 1–3
found: 2026-12-26
---

## Statement

PROVED. For integer m≥1 expand
\[
 f(v)=\frac{[v^2(v^8+14v^4+625)]^m}{(25-v^2)^{3m+1}}
 =\sum_{n=0}^{4m-2}a_nv^n+\sum_{j=1}^{3m+1}c_j((v-5)^{-j}+(-1)^j(v+5)^{-j}).
\]
Drop the j=1 terms, take the termwise rational primitive Ω with no added constant, and set A=2 Im Ω(ω), ω=−1+2i. For a prime p≠2,5 with p²>4m−1 one has v_p(A)≥−1. In the algebra F_p[i] with i²=−1 form
\[
U(X)=\sum_{\substack{k\ge1\ \mathrm{odd}\\kp\le4m-1}}
 \frac{a_{kp-1}}k X^k-
 \sum_{1\le k\le 3m/p}\frac{c_{kp+1}}k
 ((X-5)^{-k}+(-1)^{k+1}(X+5)^{-k}).
\]
Then p divides the reduced denominator of A exactly when the i-coordinate of U(ω) is nonzero.

## Why it works

CHECKED. The coefficients are integral away from 2,5 by expansion at infinity and the two poles. The shifted endpoints have norms 40 and 20. Multiply the primitive by p. Only indices n+1 or j−1 equal to kp survive, with k<p. Frobenius on ω fixes it or conjugates it, changing the i-coordinate only by sign. Thus even for split primes no choice of a square root is needed. For 3m/2<p≤3m only k=1 contributes after parity, and ω/(25−ω²)=(−1+3i)/40 gives the test 40a_{p−1}+3c_{p+1} ≠ 0 modulo p.

## Limits

The p² cutoff matters. This test concerns a single rational coefficient. It does not control common factors of the cleared pair. The v3 companion flags missing external certificates behind the density-one conclusion. I did not verify the recurrence, determinant tables, saddle analysis or ball arithmetic.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen for Haar partition functions with real exponential weights.
- Irrationality measure of π, ARGUED. Test denominator savings for other rational-integral families before optimizing saddle decay. A large denominator alone leaves primitive cancellation open.
