---
name: Local transport of the square root of a Gibbs state
does: Constructs a quasi-local unitary on a doubled spin space from uniform insensitivity to distant perturbations along a path.
use_when: A path starts at a product state and bounds on every small marginal survive arbitrary distant changes of Hamiltonian.
kind: construction
field: Quantum statistical mechanics
status: proved
checked: CHECKED the derivative in an eigenbasis and the centering identity. The localization theorem is attributed to the paper.
source: https://arxiv.org/pdf/2612.38475 Chen, Ding and Lu, Definitions 1.2 and 2.1, Theorem 2.13(i), Lemma 3.1.
found: 2026-12-24
---

## Statement

**PROVED.** On finite spin lattices in $`\mathbb Z^d`$, $`d\ge2`$, with fixed on-site dimension, let $`K_s=\sum_X k_X(s)`$ be a $`C^1`$ path on $`[0,1]`$ from an on-site Hamiltonian, with Hermitian terms of diameter at most $`a`$ and $`\sup_{s,x}\sum_{X\ni x}(\|k_X\|+\|k'_X\|)\le b`$ uniformly in volume. Write $`\sigma_K=e^{-K}/\mathrm{Tr}(e^{-K})`$. Assume its marginal on any set of diameter $`\le a`$ changes in trace norm by at most $`M e^{-r/\xi}`$ after adding any Hermitian perturbation at distance at least $`r\ge1`$, throughout the path. There is a doubled unitary evolution taking $`|\sqrt{\sigma_0}\rangle`$ to $`|\sqrt{\sigma_s}\rangle`$. Both conjugations of an operator on $`X`$ admit radius-$`r`$ approximants with error at most $`C |X|\|O\|e^{-cr^{1/[2d(2d+1)]}}`$ uniformly in $`s`$ and volume.

## Why it works

**PROVED.** Set $`\phi(u)=\tanh(u/4)/(u/4)`$, $`\phi(0)=1`$, $`\Theta_X=\phi(\mathrm{ad}K_s)k'_X-\mathrm{Tr}(\sigma_s k'_X)I`$. The derivative is a sum of $`S_X\Omega`$ for $`S_X(Y)=-\{\Theta_X,Y\}/4`$ and $`\Omega=\sqrt{\sigma_s}`$. Centering gives $`[S_X,|\Omega\rangle\langle\Omega|]\Omega=S_X\Omega`$. Replace this global projection in the action on the vector by regional equilibration and telescope in radius to localize the skew generator.

## Limits

**ARGUED.** Ordinary two-point decay is much weaker than stability to arbitrarily strong joint exterior perturbations. Constants depend on local dimension and path strength. Unitary transport of a purification does not identify physical transfer energies.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Probe a truncated gauge slab with an exterior that forces a flux sector. Failure of the marginal bound, or divergence with representation cutoff, stops transfer. Open and currently a poor fit.
