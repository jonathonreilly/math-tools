---
name: Local compensation of positive spectral moments
does: Changes a density near zero while keeping a finite table of exact integrals fixed.
use_when: A positive reserve on an interior interval can absorb finitely many signed errors.
kind: counterexample
field: Inverse problems and thermal quantum dynamics
status: proved
checked: Codex checked the Gram correction and a pair with different lower spectral edges by hand. No proof replay.
source: https://doi.org/10.5281/zenodo.25655908 §1.2
found: 2026-12-26
---

## Statement

**PROVED.** Let $a\ge0$ be a spectral density on $[0,\infty)$ continuous near zero and continuous strictly positive on an open interval $I$ away from zero. Let $f_1,\ldots,f_r$ be continuous real kernels with finite absolute integrals against $a$ and linearly independent restrictions to $I$. For any finite $d\ge0$ one can replace $a$ by a nonnegative density continuous near zero with value $d$ there, preserving every $\int f_i a$ exactly. Changes are confined to an arbitrarily short interval at zero and a compact subset of $I$.

## Why it works

**CHECKED.** Interpolate between $d$ and $a$ with a cutoff on width $\ell$. The integral errors $v$ are $O_d(\ell)$. Use a nonnegative compactly supported bump $\chi$ in $I$ positive near a set of independent evaluation points. The Gram matrix $G_{ij}=\int\chi f_if_j$ is invertible. Subtract $\chi\sum_j(G^{-1}v)_j f_j$. The correction is uniformly small where the old density has a positive lower bound.

## Limits

**CHECKED.** The constant depends on the inverse Gram matrix and reserve. Independent analytic kernels stay independent on an open interval in a connected domain. A bound on regularity, prescribed atom counts or a required Hamiltonian realization can preclude the modification.

## Tried on

- Yang–Mills mass gap (2026-12-26). **CHECKED · worked for measures.** Add a small bump reaching zero to a density supported above 1 and positive on $(2,3)$. Restore total mass and any finite set of distinct positive Laplace readings. The lower edge changes. **ARGUED · open for Wilson measures.** Check compatibility of all transfer directions and integer multiplicities before treating this as a physical example.
