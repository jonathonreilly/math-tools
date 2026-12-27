---
name: Super-lumping and a common random transition matrix
does: Converts exact consistency under every coordinate restriction into a mixture of independent updates.
use_when: A family of kernels is defined for every system size and restrictions give literally the smaller kernel.
kind: rigidity
field: Probability
status: proved
checked: CHECKED the marginal identification and finite-family counterexample.
source: https://arxiv.org/pdf/2612.39704 Andrew Lin, Definition 1.1, Theorem 1.2 and its proof in §2.
found: 2026-12-24
---

## Statement

**PROVED.** Let $`X`$ be countable and $`K_n`$ Markov kernels on $`X^n`$ for every $`n\ge1`$. From each deterministic input, projecting the output to any $`i_1<\cdots<i_m`$ has law $`K_m`$ at the corresponding input subsequence. Then one probability $`\nu`$ on row-stochastic matrices satisfies $`K_n(x,y)=\int\prod_i M(x_i,y_i)d\nu(M)`$ for every $`n,x,y`$.

## Why it works

**PROVED.** Feed independent inputs of a fixed full-support law. The paired input-output sequence is spreadable, hence a mixture of iid pairs. The input marginal in the mixture is fixed almost surely, as its event frequencies have zero limiting variance. Divide each pair law by this fixed marginal row by row. Full support recovers the identity at every input.

## Limits

**CHECKED.** Consistency up to size two is insufficient. With binary values output 01 or 10 equiprobably regardless of input and use fair singletons. At equal inputs the covariance is negative, impossible for a mixture of identical independent updates. Conversely a shared random bit can survive perfect consistency.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Delete one neighboring block and compare conditional kernels. Dependence on a deleted staple destroys the hypothesis. Direct use for Wilson link updates fails, and a coarse representation remains open.
