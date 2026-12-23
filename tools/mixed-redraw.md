---
name: Matrix variance lower bound from double redraws
does: Bound vector variance below using only single and mixed second differences.
use_when: One needs a lower bound for simultaneous refresh and first harmonics miss high-order products.
kind: bound
field: Probability
status: proved
checked: Scan author derived the Schur form, inverse-free trial and parity counterexample
source: [C224 decomposition](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/224-bridge.md) [2026-12-21 L218–251](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L218-L251)
found: 2026-12-21
---

## Statement

Condition on an exterior making finitely many coordinates independent, use conditional expectations throughout, $D_i$ subtracting the mean over coordinate $i$. For square-integrable vector $u$ put $A_i=E(D_i u)(D_i u)^\top$, $B_i=\sum_{k\ne i}E(D_iD_k u)(D_iD_k u)^\top$. Then $\operatorname{Cov}u\succeq\sum_i A_i(A_i+B_i)^\dagger A_i$. Each summand dominates $A_iL_i+L_i^\top A_i-L_i^\top(A_i+B_i)L_i$ for exterior-measurable matrices.

## Why it works

An orthogonal product component on $S$ of covariance $H_S$ contributes $H_S,|S|H_S$ to $A_i,A_i+B_i$ for $i\in S$. Use the PSD two-by-two block with diagonal $H_S/|S|,|S|H_S$ and cross $H_S$, then sum and take Schur complements. Independent four-corner differences have four times the mixed covariance.

## Limits

Exact for pure parity. For $N^{-1/2}(\sum x_i+\prod x_i)$ on independent signs, $N>1$, it gives $4/(N+1)$ against variance $1+1/N$.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. Project out [linear coordinates](ordered-harmonics.md) first and apply this to the orthogonal residual. Adding both bounds on the same variance can double count. Try the last two Krylov columns first.
