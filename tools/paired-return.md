---
name: Conditional diagonal return with signed normalization
does: Control mutual information by an outcome-weighted diagonal and split off the normalization gain.
use_when: Two exchangeable observations arise from a positive Markov operator.
kind: bound
field: Information theory
status: proved
checked: 2511 W2–W8 verified the finite chain and sign
source: [Methods L91–145](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L91-L145), [check C77–87](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L77-L87)
found: 2026-12-19
---

## Statement

Let $(X,Y)$ have common law $\mu$ marginally and PSD conditional operator $Kf(x)=E[f(Y)|X=x]$. Apply a finite channel independently on both sides, with marginal $p_i>0$ and joint $q_{ij}$. Then $I(X;U_Y)\le H=\sum p_i\log(q_{ii}/p_i^2)\le\log\sum q_{ii}/p_i$. For a refined reading, given prefix $u$ write $p$ for the one-side next law, $Q$ for the next pair given both prefixes $u$, $q$ its marginal. The exact increment is $E_u[\sum p_i\log(Q_{ii}/q_i^2)-2D(p\|q)]$ under the single prefix law, assuming positive cells.

## Why it works

For likelihood $g_i$, $\|Kg_i\|^2\le\langle g_i,Kg_i\rangle=q_{ii}$. Apply the posterior second moment before summing logs. Factor the two joint diagonals to obtain the increment.

## Limits

The increment can be negative. Exact copying of probabilities $1-\epsilon,\epsilon/m,\ldots$ costs Shannon entropy here but $\log(m+1)$ after Jensen, while squared affinity averages to $(1-\epsilon)^2+\epsilon^2/m$.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Keep the true marginal and the negative KL for previous paired pins. Many independent correlated cells still cost a positive amount per recovered bit.
