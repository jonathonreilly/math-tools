---
name: Pair-specific clearing in a product of record differences
does: Excludes dense clusters of small signed reciprocal minima by reusing prime divisibility across six cutoffs.
use_when: Many records involve the same large primes but clearing every pair at the last denominator costs too much.
kind: bound
field: Number theory
status: proved
checked: Codex checked local divisibility and height coefficients. Lean verified the minimum exponents and the strict surplus.
source: https://github.com/jrusakie/erdos-317/blob/dc5d1d27f34388601fc03b17ea716f991309b342/317.pdf pp. 2–4, equations (1)–(5) and Lemma 3
found: 2026-12-26
---

## Statement

**PROVED** Let \(M(n)\) be the least positive \(\sum_{j=1}^n\delta_j/j\) with \(\delta_j\in\{-1,0,1\}\), \(L_n=\operatorname{lcm}(1,\dots,n)\), \(h=-\log M\). For sufficiently large \(a_1\) there are no six integers \(a_1<\cdots<a_6\) with strictly increasing \(u_i=h(a_i)\), \(a_{i+1}\le(253/250)a_i,\ u_i\ge(349/400)a_{i+1}\) for \(i<6\), and \(u_6\ge(349/400)a_6\).

## Why it works

**CHECKED** For any strictly increasing records form the positive integer
\[
 \prod_i(L_{a_i}M(a_i))^2
 \prod_{i<j} L_{a_j}^2(M(a_i)^2-M(a_j)^2).
\]
A prime active at \(r\) cutoffs (\(a_i/2<p\le a_i\)) sees just the \(p\)-digit after clearing at any relevant common denominator. If \(z\) active digits vanish, the exponent is at least \(2z+2\binom z2+\binom{r-z}2\) since nonzero signs disappear on squaring. Minimizing gives \(0,0,1,3,5,8,12\) for \(r=0,\dots,6\). The log upper bound is \(2\sum_{j=1}^6 j\log L_{a_j}-2\sum_i(7-i)u_i\).

**PROVED** Write the cutoffs as \(a,b,c,d,e,f\). Since \(f<2a\), integrate the stepwise prime costs over the ordered twelve endpoints using the prime number theorem (CITED). Subtraction gives
\[
 2a-1.5b-5c-7d-10.5e-14f+2\sum_i(7-i)u_i\le o(a).
\]
Inserting the height bounds and comparing to \(c\) forces a surplus above \(c/100\). **CHECKED** With \(R=253/250\) the lower bound divided by \(c\) is
\(2/R^2+8.97/R+3.725-0.02R-5.265R^2-8.765R^3\). The [integer checks](../work/2026-12-23/b02/Numbers.lean) enumerate every \(z\) and clear \(1000\cdot250^3\cdot253^2\) in this comparison. No companion code was used.

## Limits

Ties give zero factors. The source groups equal heights before choosing six records. The numerical surplus is asymptotic. I did not audit the separate upper-density argument in full.

## Tried on

- Erdős 317 (2026-12-26) — PROVED intervals with \(M(n)>e^{-0.873n}\), still short of the exponent \(\log 2\).
- Yang–Mills (2026-12-26) — ARGUED no analogue of the isolated prime digit for real transfer data.
