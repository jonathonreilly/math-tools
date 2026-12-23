---
name: Cycle trace for a shuffled likelihood
does: Price the residual information after forgetting a random matching.
use_when: The likelihood kernel is square integrable but individual matrix entries are dependent.
kind: counting
field: Information theory
status: proved
checked: Scan author checked the symmetric-power coefficient and perfect-bit test
source: 2311.05874 [Paslev and Huleihel, Lemma 1, (67)–(73)](https://arxiv.org/pdf/2311.05874#page=17) [2026-12-20 L356–372](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L356-L372)
found: 2026-12-20
---

## Statement

Let $R=dP/d(P_XP_Y)\in L^2$, $K:L^2(P_Y)\to L^2(P_X)$ its integral operator. List eigenvalues of $K^*K$ as $1,\tau_1,\ldots$ with constant first. Under independent iid lists, $\mathcal L=\operatorname{per}(R(X_i,Y_j))/n!$ satisfies $E_0\mathcal L^2=[z^n]\,(1-z)^{-1}\prod_i(1-z\tau_i)^{-1}$. Mutual information between lists after shuffling true pairs is at most the log of this coefficient.

## Why it works

Relabel to fix the first permutation in the square. Each length-$k$ cycle of the other integrates to $\operatorname{Tr}((K^*K)^k)$. Summing cycle multiplicities exponentiates the trace series with weights $z^k/k$.

## Limits

For $\tau_i\le q<1$ the log cost is at most $\sum\tau_i/(1-q)$. One perfect common bit makes the infinite product diverge at one, but the coefficient is $n+1$.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. Add $s\log(n!)/\log2$ for the [matching](shuffle-information.md) and divide by $n$. Avoid assuming a spectral bound on omitted directions.
