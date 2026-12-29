---
name: Exchangeability after sparse deletions
does: Approximate a specified surviving pair with an absolute error uniform in the number of candidates.
use_when: Each independent deletion can hit at most one of many competing sites.
kind: comparison
field: Probabilistic sieves
status: proved
checked: Codex checked the exact total variation distance and pair normalization by hand.
source: https://doi.org/10.5281/zenodo.25655418 §5 p. 6, Lemmas 5.2–5.3
found: 2026-12-26
---

## Statement

PROVED. Take $s\ge2$ specified integers in a window of diameter less than $z$, and independently delete one uniformly chosen residue class for every prime $z<p\le y$ with $z\ge2$. Let $q$ be the probability that exactly two designated integers survive and all others die. Write $\epsilon_2=\sum_p p^{-2}$ and $u=\exp(-\sum_p p^{-1})$ over the deleting primes. Then
$$|q-u^2(1-u)^{s-2}|\le\frac{2s}{s-1}\epsilon_2\le4\epsilon_2.$$
Only distinctness modulo each prime is needed.

## Why it works

CHECKED. At prime $p$ replace a zero-or-one hit vector by independent Poisson counts of mean $1/p$. With $\lambda=s/p$ the only surplus in the original law is at the singletons, totalling $\lambda(1-e^{-\lambda})\le\lambda^2$. Product coupling costs $s^2\epsilon_2$. Compare the **count** event of two survivors. Both laws are exchangeable, so divide the error by $\binom{s}{2}$ to recover a particular pair. This cancels the full size penalty.

## Limits

This is absolute error. Summing it over indefinitely many candidate next ranks fails. The paper separately conditions on the endpoints and uses CITED negative association for tails. The later weighted singular-series estimate and rank-to-window comparison are outside this lemma and were not verified.

## Tried on

- Lemke Oliver–Soundararajan bias for consecutive primes (2026-12-26) — ARGUED, the surrogate wheel admits this calculation. Actual primes would require joint estimates replacing independent deletions. Shared residue hits immediately invalidate the coupling.
- Yang–Mills (2026-12-26) — ARGUED, no use seen. Translation symmetry alone does not make all unordered pairs exchangeable.
