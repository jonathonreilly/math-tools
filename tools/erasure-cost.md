---
name: Counting distinct erasers of a prescribed word
does: Bounds the probability that a random pattern with many missing sites belongs to a short list.
use_when: After conditioning on a coarse mask, each independent cause can erase at most one remaining site.
kind: concentration
field: Probabilistic number theory
status: proved
checked: Codex checked negative pair covariance and the conditional injection estimate.
source: https://github.com/jrusakie/erdos-675/blob/5894d927f5795fdaa49517155d4dd8c79fbf459b/675-squarefree.pdf pp. 5–6, §3, Theorem 3 lower bound
found: 2026-12-26
---

## Statement

**PROVED** (conditional step). Fix a finite set \(B_0\) of sites. Independent trials indexed by a finite or countable family \(p\) each erase at most one site, with probability \(r_p\) for each specified site, \(|B_0|r_p\le1,\ R=\sum r_p<\infty\). Let \(W\) be the survivors and \(J=|B_0\setminus W|\). Then \(\mu=EJ=|B_0|(1-\prod(1-r_p))\), \(\operatorname{Var}J\le\mu\). For any fixed list of \(L\) words and integer \(0<m<\mu\),
\[
 \Pr(W\text{ listed})\le\mu/(\mu-m)^2+LR^m.
\]

## Why it works

**CHECKED** For two sites, joint survival has factors \(1-2r_p\le(1-r_p)^2\). Erasures have the same covariance. Use Chebyshev for too few erasures. Each candidate with at least \(m\) deletions specifies \(m\) missing sites. Their causes are distinct. Summing over injections costs at most the full product sum \(R^m\), with no choice of \(m\) sites charged. The list can depend on a previously exposed mask.

**PROVED** For power-free blocks put \(x=N^{1/k},\ r_p=p^{-k}\) for primes above \(x\). Then \(R\sim x^{1-k}/((k-1)\log x)\) by the prime number theorem (CITED). The mask has size \((1/\zeta(k)+o(1))N\), giving a typical first-occurrence log lower bound \((1/\zeta(k)-\epsilon)x\).

## Limits

This is a typical-pattern estimate, with natural density in starting offset taken before \(N\) grows. It does not locate the first return of a special fixed word. I checked the probability argument, not the full passage to arithmetic densities.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use without an independent cause representation. One field fluctuation can simultaneously affect many loops.
