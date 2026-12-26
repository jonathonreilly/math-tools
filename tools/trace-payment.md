---
name: Deleting a state while preserving the starting and charging law
does: Reduce a reversible cover-cost problem by one vertex while retaining separate first and last payments.
use_when: A variational choice gives the same law to starting vertices and occupation charges.
kind: comparison
field: Reversible Markov chains
status: proved
checked: Renewal accounting including failed excursions (Codex, by hand)
source: https://hexagonmath.org/2612.08277v1 §2 equation (1) and Appendix B.3 p. 17
found: 2026-12-26
---

## Statement

PROVED. On a connected undirected loopless weighted graph with at least three vertices, $c_{jk}=c_{kj}\ge0$, $a_j=\sum_k c_{jk}$, run the jump chain $c_{jk}/a_j$ from a probability $\mu$. Charge $\mu_j/a_j$ on departure until coverage, expected total $\Gamma$. Delete $i$. For $j,k\ne i$, $j\ne k$, use
$$c'_{jk}=c_{jk}+c_{ji}c_{ik}/a_i,\qquad\mu'_j=\mu_j+\mu_i c_{ij}/a_i.$$
Let $\Gamma'$ be defined identically on this new graph. Let $t_i$ be the least expected charge to hit $i$ over starts outside $i$, using the original costs, and $p_i$ its probability of being discovered last. Then
$$\Gamma\ge\Gamma'+\mu_i^2/a_i+p_i t_i.$$
A stationary distribution of the last-discovery transition matrix gives $p_i=\mu_i$ simultaneously.

## Why it works

CHECKED. If the start is $i$ pay the initial charge separately. The first surviving state has law $\mu'$. At $j$ a trial costs in expectation $(\mu_j+\mu_i c_{ji}/a_i)/a_j$. It fails by returning through $i$ with probability $c_{ji}^2/(a_i a_j)$. The geometric renewal equation gives expected accumulated cost $\mu'_j/(a_j-c_{ji}^2/a_i)=\mu'_j/a'_j$. The successful destination follows $c'_{jk}/a'_j$. Correlation between cost and destination is harmless since one decides to take a step before the trial. Stop upon coverage of survivors, then charge the missing final visit if needed.

## Limits

The reduced law need not be stationary for the new last-discovery kernel. The paper minimizes jointly and scales using a trace loss $a_i+\sum_{j\ne i} c_{ij}^2/a_i$. I did not verify its size-dependent exclusions or finite certificates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Cover cost is a path observable of a reversible chain and does not estimate the full physical transfer trace.
