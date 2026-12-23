---
name: Centered edge trials for opposite forecasts
does: Upper bound a signed crossing using trial functions and an explicitly paired residual.
use_when: A full inverse is inaccessible but a few local conditional variances are available.
kind: bound
field: Probability
status: proved
checked: Scan author checked the residual direction and exact sign-chain cost
source: [2026-12-22 L182–193](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L182-L193)
found: 2026-12-22
---

## Statement

In a [Markov chain](guard-loss.md) $L-X_0-\cdots-X_k-R$, $k\ge1$, use Hilbert readings $u(L),v(R)$ of squared $L^2$ norms at most $V>0$, $a_i=E[u|X_i], b_i=E[v|X_i], C=E[u\cdot v]$ and $T_i f=E[f(X_i)|X_{i+1}]$. Take square-integrable $g_i(X_i,X_{i+1})$ with $E[g_i|X_i]=0$, $e_i=b_{i+1}-E[g_i|X_{i+1}]$. Then $C_+/V\le(\sum E\|g_i\|^2/(k^2 V))^{1/2}+(\sum E[a_{i+1}\cdot e_i])_+/(kV)$.

## Why it works

Subtract $a_i$ against $g_i$ and telescope the squared forecast changes. For $g_i=\phi_i(X_{i+1})-E[\phi_i|X_i]$, the fitted part is $B_i\phi_i$ and cost $\langle\phi_i,B_i\phi_i\rangle$ for $B_i=I-T_iT_i^*$. Taking $\phi_i=p(I+pB_i)^{-1}b_{i+1}$ leaves a resolvent residual for $p>0$.

## Limits

Null Gram directions supply no correction. Exact inversion of a sign channel costs $1/(1-\rho^2)$ per squared forecast, order $k$ at $\rho=e^{-c/k}$.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Fit spatial stress differences by their conditional variance Gram matrix. Cost $O(kV)$ and normalized residual $O(k^{-\epsilon})$ suffice for summability at geometric scales. A persistent positive residual defeats this fit.
