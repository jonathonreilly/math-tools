---
name: Extending a practical product by blocks of cyclotomic factors
does: Propagates practicality for both signs of a power when the exponent acquires a small new prime to any multiplicity.
use_when: Several exponential integers have to stay practical as their exponents are enlarged.
kind: construction
field: Elementary number theory
status: proved
checked: Codex derived the block deficit identity and checked the finite initial products and weight inequalities in Lean.
source: https://hexagonmath.org/pdf/2612.07567v1 §§1–3 and 5, Lemmas 1–3, pp. 2–5 and 7
found: 2026-12-28
---

## Statement

PROVED. An integer \(N>0\) is practical if each integer from 1 to \(N\) is a sum of distinct divisors of \(N\). Use \((x,c)=(9,2)\) or \((3,6)\). Take an odd \(h\ge400\) such that both \(c(x^h-1)\) and \(c(x^h+1)\) are practical. Order **all** divisors \(d_1,\ldots,d_k\) of \(h\), put \(w_i=\varphi(d_i)\), and require
\[
 E_i=w_i+1-\sum_{\ell<i}(w_\ell-1)\le8
\]
in that order. If \(p\) is an odd prime, \(p\nmid h,\ p\le h/10\), then \(hp^e\) meets these same requirements for **every** integer \(e\ge1\).

PROVED starting values are \(3\cdot7\cdot13\cdot17\) for \((9,2)\), and \(5\cdot11\) times the product of the primes from 19 to 83 inclusive for \((3,6)\).

## Why it works

PROVED. A practical prefix \(N\) accepts any positive integral multiplier at most \(\sigma(N)+1\), where \(\sigma\) sums divisors. In the prime-factor criterion each next prime must be at most one plus the previous divisor sum. Sufficiency follows by adjoining each prime-power block as translated intervals of attainable sums. Sorting a permitted list by swapping adjacent inversions keeps the inequalities. This permits shared factors in the **product**.

For odd \(h\), evaluate the cyclotomic factorization at \(x\) and \(-x\) and take absolute values. Möbius inversion bounds the absolute logarithmic error from \(\varphi(d)\log x\) by \(\sum_{m\ge1}1/(x^m-1)\le x/(x-1)^2<\log x\). Thus \(E_i\le0\) makes the factor smaller than the accumulated product for either sign.

CHECKED by hand. Keep the initial list, then append \(p^jd_i\) in successive layers \(j=1,\ldots,e\). Older layers contribute \(hp^{j-1}-jk\) by the totient divisor sum. Multiplying each weight by \(\lambda=p^{j-1}(p-1)\) gives
\[
 E'_{j,i}=\lambda E_i-i(\lambda-1)-(hp^{j-1}-jk)
 \le p^{j-1}[8(p-1)-h+k]<0.
\]
Here \(j\le p^{j-1}\) and \(k\le2\sqrt h\le h/10\). The original slack is paid just once. No factorization of the new cyclotomic values is needed.

PROVED. For the large starting value, group the weights from any subset of \(v_i=p_i-1\) for primes 19 through 83 by its product \(W\). Its four weights are \(W,4W,10W,40W\). Handle the empty set and singletons first. The other blocks in increasing \(W\) need at most \(25W+4\) in prior credit. The sum \(S\) of **strictly** smaller subset products, with multiplicity, exceeds \(7W/15\). For a noninitial subset replace one selected entry by its missing immediate predecessor. For a proper initial segment of size \(k\ge2\), replace the first and another member by one later entry, getting at least 14 subsets each above \(W/18\) and below \(W\). For the full set use \(\prod(1+1/v_i)>22/15\). Prior credit is at least \(54S-3>25W+4\).

## Limits

CHECKED. The starting orders, four cleared product identities, ordinary multiplier comparisons, two exceptional divisor sums and full-set ratio are covered at the level of explicit arithmetic in `work/Practical.lean`. Matching the tables to prime indices, the subset argument and the unbounded induction are hand arguments. No Lean proof of practicality itself. New primes in the **exponent** must be absent. When adjoining \(mq\), take the full valuation in \(mq\) of each prime in \(m\) during the first pass. Only then test primes confined to \(q\) against the enlarged bound.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no use identified.** The scalar credit grows by exact multiplicativity on disjoint prime supports. There is no corresponding identity for interacting plaquette blocks. The hypothesis fails before a cutoff estimate can be tested.
- **Prescribed patterns of practical numbers. PROVED** for the five offsets \(0,\pm2,\pm6\) in the paper, together with the simultaneous choice in [the companion construction](practical-exponents.md). Further patterns would need compatible exponent equations and independently verified initial products.
