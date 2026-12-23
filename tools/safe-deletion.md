---
name: Threshold-preserving deletion with probability recovery
does: Track the exact loss of a lower-tail event while stripping weighted Bernoulli variables.
use_when: Deleting an arbitrary summand can raise a conditional mean.
kind: concentration
field: Probability
status: proved
checked: Dec 14 scan identifies rational certificates, no kernel check
source: [arXiv 2612.17934](https://arxiv.org/abs/2612.17934) Lemma 2.3 and Thm 1.1, [2026-12-14 L13–16](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-14-luna.md#L13-L16)
found: 2026-12-14
---

## Statement

For $T=\sum v_i C_i$ with $v_i>0$, independent Bernoulli$(q)$, $0<q<1$, fix $\lambda>0$. Write $\zeta=P(T<\lambda),e=E(T\mid T<\lambda),G=ET-e,R=\lambda-e$. There is an order of deletion with $e'\le e$, $0\le\Delta=G-G'\le qv_i$ and $\zeta/\zeta'\ge\max(1-q,1-\Delta/R)$ at each step. Thus $\zeta_0\ge\prod_j\max(1-q,1-\Delta_j/R_0)$ with $\sum_j\Delta_j=G_0$.

## Why it works

The weighted conditional covariances sum to the conditional variance. Choose a nonnegative one and condition that coordinate to zero. On the lost event the old sum was at least the threshold.

## Limits

The order depends on the law. The paper's full sharp bound $P(T\ge ET)\ge q$ for $q\le1/3$ also uses joint moments, four-color Fourier estimates and rational certificates.

## Tried on

- Yang–Mills mass gap (2026-12-14): Untested. Seek a compact residual inequality after exclusions. Correlated Haar weights fail the independent zero-branch test.
