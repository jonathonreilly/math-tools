---
name: Simulating multiplicity by parity of prime subsets
does: Encode repeated divisor contributions with distinct exponents and control errors on every initial interval.
use_when: A full-period correction must leave a much shorter prefix almost unchanged.
kind: construction
field: Binary expansions and divisor sums
status: proved
checked: CHECKED by Codex by factoring the signed subset sum and verifying the carry direction
source: https://hexagonmath.org/2612.09502v1 §2 Lemma 5 and §§3.1–3.3, pp. 4–6
found: 2026-12-29
---

## Statement

PROVED. Fix integers \(P,K\ge1\), \(0<\epsilon\le1\). Using a finite pool of primes beyond any prescribed bound and P, one can select distinct exponents \(P\prod_{p\in S}p\) for nonempty subsets S so their divisor count at Pv equals
\[
 B(v)+W(v),\quad B(v)=2^{z(v)-1}{\bf1}_{z(v)>0},\quad
 W(v)={\bf1}_{G\text{ hit}}\sum_{i=1}^K{\bf1}_{I_i\text{ hit}},
\]
where z counts pool primes dividing v, a hit means at least one divides v, and \(G,I_i\) partition the pool. The period mean of \(K-W\) is \(\le\epsilon\), and for every integer \(Y\ge1\) the mean on \(1,\ldots,Y\) of \(|W-K{\bf1}_{G\text{ hit}}|\) is \(\le\epsilon\).

## Why it works

Take all odd subsets. Toggle each subset contained in \(G\cup I_i\) meeting both groups. There is no overlap of toggle lists. The signed count factors as two sums of \((-1)^{|S|}\) over nonempty subsets of dividing primes, each −1 on a hit. Give each group reciprocal sum at least \(\log(8K/\epsilon)\). Period misses are at most \(\epsilon/(8K)\) by independence. Choose G last, beyond the prefix length after which every private miss frequency is at most \(\epsilon/(4K)\). Earlier prefixes never activate G.

## Limits

B is essential. Each nonzero B contributes one in total fractional tail cost over all distances since \(\sum_{\ell\ge1}\{2^{a-\ell}\}=1\) for integral \(a\ge0\). For a periodic discrepancy \(\delta=\{r-y\}\) with \((2^P-1)\delta\) integral, choose \(K=(2^P-1)\delta+1\). A full correction j steps ahead at the next multiple of P leaves \(2^{-j}(1-\delta)\) modulo one. Without the extra unit one can approach a dyadic target from the wrong side. The pool can be enormous. I did not check the profinite realization theorem.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No use seen for continuous Wilson weights.
- Erdős's Mersenne subsum irrationality question (2026-12-29) — PROVED as an obstruction in Theorem 1. Density-one digit matching does not force rationality. An argument must see exceptional carries or exact equality.
