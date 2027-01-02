---
name: Simultaneous carry control by individual digit sums
does: Certifies binomial divisibility for every smooth cofactor in a base-dependent range outside one sparse exceptional set.
use_when: Digits of different multiples are correlated but each stripped unit permutes complete residue blocks.
kind: concentration
field: Number theory
status: proved
checked: Codex checked the unit permutation, high-digit allowance and union-bound exponent.
source: https://github.com/jrusakie/erdos-700/blob/82444925a704cc9bcc7311f8743a1200bd5b28e9/cofactors.pdf pp. 1–3, Lemma 2 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** For composite \(n\), \(f(n)=\min_{1<j\le n/2}\gcd(n,\binom nj)\). Outside \(O(Xe^{-\sqrt{\log X}/16})\) primes \(p\le X\), one has \(f(mp)=m\) simultaneously for all integers \(m\ge2\) with \(\log m\log P(m)\le(\log p)/64\), where \(P(m)\) is the largest prime divisor.

## Why it works

**CHECKED** Write \(s_q\) for base-\(q\) digit sum. It suffices for each prime \(q\mid m\) that for some integer \(L\ge0\), \(s_q(at)/(q-1)\ge5L/14\) for \(1\le a<m\), while \(s_q(mt)/(q-1)+v_q(m)\le10L/14\). Legendre's formula then gives \(m\mid\binom{mt}{jt}\) for \(1\le j<m\). For \(t=p>m\), other indices give gcd at least \(p\), and index \(p\) attains \(m\) by Lucas (CITED).

For \(T=\sqrt{\log X}\), take \(q\le e^{T/8}, L=\lfloor\log_q X\rfloor,\ a\le\exp(T^2/(64\log q))\). Remove all \(q\)-powers from \(a\), leaving a unit \(u\). Its multiplication permutes residues mod \(q^L\), so normalized low digit sums of \(ut\) lie in \([5L/14,9L/14]\) except with probability \(2e^{-2L/49}\) or less on complete blocks by Hoeffding (CITED). Integer samples up to \(X\) cost at most a factor two. The union exponent saves \(8(2/49-1/64)-1/8=15/196>1/16\). For \(a=m\) remaining digits plus the removed valuation cost at most \(\log_q m+2\le L/14\) eventually.

## Limits

The exceptional set allows isolated bad primes. Large powers of two can fail by the central binomial coefficient. I did not audit the best possible range.

## Tried on

- Erdős 700(i) (2026-12-26) — PROVED simultaneous sufficient region, no classification of all composites.
- Yang–Mills (2026-12-26) — ARGUED no use. A sparse exceptional set can contain a specified cutoff trajectory.
