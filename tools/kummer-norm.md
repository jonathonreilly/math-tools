---
name: Excluding ramification by a local condition on the global norm
does: Remove a possible ramification prime without requiring control of the whole class group.
use_when: Only one prime can carry a nondivisible valuation and an independent local splitting condition is available.
kind: rigidity
field: Algebraic number theory
status: proved
checked: CHECKED by hand, norm valuation and congruence obstruction
source: https://arxiv.org/pdf/2612.35775v1 Lemma 7.6, pp. 16–17
found: 2026-12-26
---

## Statement

PROVED ([Lemma 7.6](https://arxiv.org/pdf/2612.35775v1#page=16)). Let \(r\ge5\) be prime and \(K=\mathbb Q(\zeta_r+\zeta_r^{-1})\). Assume 2 is inert and \(2^{r-1}\not\equiv1\pmod{r^2}\). A class in \(H^1(G_K,\mu_r)\) unramified away from \(2r\) and trivial at the unique prime over \(r\) is unramified at 2.

## Why it works

CITED Kummer theory with the natural action identifies the class with \(\alpha\in K^\times/K^{\times r}\). Away from \(r\), unramified means valuation divisible by \(r\) since units acquire roots over the maximal unramified extension. Put \(n=(r-1)/2\) and \(t=v_{(2)}(\alpha)\). CHECKED the absolute field norm is \(\pm2^{nt}b^r\) for rational \(b\ne0\), including negative valuations. It is an \(r\)-th power in \(\mathbb Q_r\) by the single completion at \(r\). If \(r\nmid t\), Bézout gives \(2=x^r\) for a local unit. Raising \(x^{r-1}=1+ru\) to power \(r\) contradicts the congruence hypothesis.

## Limits

The norm sees only a sum of valuations for split primes. No triviality of the everywhere unramified class is claimed. I did not check the separate stable-lattice construction.

## Tried on

- Generalized Fermat equations (2026-12-26) — PROVED application in Theorem 7.8. A residual extension forced to ramify at 2 contradicts the lemma.
- Yang–Mills (2026-12-26) — ARGUED no use seen.
