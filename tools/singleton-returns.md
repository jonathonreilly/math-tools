---
name: Conditional singleton cancellation with return weights
does: Remove a singleton label from a signed path sum without destroying cancellation.
use_when: Returns, sieve weights or degree normalizations depend on the singleton being averaged.
kind: counting
field: Analytic number theory
status: claimed
checked: none
source: [T6:38–141](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/ordinary-two-point-correlations.pdf) and [Methods L398–403](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L398-L403)
found: 2026-12-19
---

## Statement

For a finite path sum condition on the other labels $\mathcal G$. If the only explicit mark $X$ has $E(X|\mathcal G)=0$, the remaining factor $W$ including all returns must stay inside $E(XW|\mathcal G)=\mathrm{Cov}(X,W|\mathcal G)$ for real square-integrable factors. For instance write $W=D^{-1}R$, where $D>0$ is the random degree and $R$ comprises the remaining visits. Assume conditional second moments exist for the weighted factors and $0<E(D^{-1}\mid\mathcal G)<\infty$. Under the law $Q$ tilted conditionally by $D^{-1}$ the exact contribution is $E(D^{-1}\mid\mathcal G)[\mathrm{Cov}_Q(X,R\mid\mathcal G)+E_Q(X\mid\mathcal G)E_Q(R\mid\mathcal G)]$. Sum these terms over the paths. Cancellation requires controlling both terms even at a singleton.

## Why it works

In the proposed two-band graph, multiplier primes supply weights and return constraints, while a different band carries centered marks. Encode first visits by a tree and expose repeated labels as constraints. Subtract the conditional mean of the entire remaining weight before using a norm.

## Limits

A sieve expansion may restore excluded paths. For a fair sign $X$, $W=1+X$ gives unit cost despite centering.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test adjacent squares under the same paired pins. Unconditional centering fails when the old likelihood correlates with the forecast.
