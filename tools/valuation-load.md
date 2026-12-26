---
name: Valuation capacity with an abundant-divisor obstruction
does: Count forced prime powers with multiplicity and use local overabundance to exclude low exponents.
use_when: Several divisor sums compete for support at the same primes.
kind: counting
field: Multiplicative number theory
status: proved
checked: CHECKED by Codex by expanding the defect and checking the factor identities and abundant product in Lean
source: https://doi.org/10.83249/02xf-ba52 Theorem 2.2 pp. 2–3 and Theorem 5.1(4) p. 5
found: 2026-12-26
---

## Statement

**PROVED.** Suppose \(N\) is odd, \(3\nmid N,\ \sigma(N)=2N\). Let \(v_r\) denote prime exponents, \(S_2=\{p:v_p=2\}\), \(U=\{r\mid N:r\text{ prime},\,r\equiv1\bmod3\}\), \(H=\{r\in U:v_r\ge4,\ v_r\text{ even}\}\), \(R=\{r\mid N:v_r\ge4\text{ even},\,r\notin U,\ r\text{ prime}\}\). Put \(C=\sum_{p\in S_2}\Omega(p^2+p+1)\) counting prime factors with multiplicity and \(W(R)=\sum_R v_r\). Then
\[
12|S_2|+44|R|+1\le5C+11\sum_H(v_r-4)+16W(R)
\ \Longrightarrow\ 11\omega(N)\le4\Omega(N)+8 .
\]
Separately, exact exponent two at \(5,11,2801,17351\) forces \(41\nmid N\) and \(v_{21787}\ge6\).

## Why it works

**CHECKED.** The odd product of the specified square divisor sums divides \(N\) simultaneously. Its primes have order-three witnesses modulo them and belong to \(U\), which is disjoint from \(S_2\). Thus \(C\le W(U)\) even at collisions. There is one odd exponent \(v\) at an Euler prime \(q\equiv1\bmod4\), also \(1\bmod3\) since \(q+1\mid2N\). Four times the target slack \(4\Omega+8-11\omega\) equals the premise's right minus left with \(C\) replaced by \(W(U)\), plus \(11(v-1)\).

The four squares force \(7,19,31,13,37,43,21787\). The first three and last are \(3\bmod4\). If 41 also occurs, \(M=(5\cdot7\cdot11\cdot19\cdot31)^2\,13\cdot37\cdot41\cdot43\) divides \(N\), impossible since \(\sigma(M)>2M\) and the divisor reciprocal sum increases under divisibility. The last prime cannot have exponent two by its residue modulo three, or four since \(41\mid\sigma(21787^4)\).

## Limits

The load inequality is sufficient and remains open in general. The local Lean checks cover numerical products and divisibility, excluding primality proofs and the general reduction. I did not audit the other combinatorial branches.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no use seen.** There is no simultaneous divisibility budget.
- Odd perfect numbers (2026-12-26) — **ARGUED, open.** Seek additional forced primes only for exponent distributions failing the displayed test.
