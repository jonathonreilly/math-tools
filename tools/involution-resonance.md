---
name: Resonant cancellation for exchanged involutions
does: Eliminate the translation-odd first-order perturbation of a two-layer unitary without diagonalizing its free modes.
use_when: Two involutory layers are exchanged by a shift and local perturbations commute with at least one layer.
kind: algebraic
field: Floquet theory
status: proved
checked: Reader verified conjugations and the sum-of-commutants condition by hand
source: https://arxiv.org/pdf/2612.40850 Appendix A (A6)–(A9), pp. 20–21
found: 2026-12-26
---

## Statement

PROVED in the circuit, CHECKED abstract form. On a finite-dimensional Hilbert space let $O,E$ be unitary involutions, $U=OE$, $\mathcal P(X)=\sum_z P_z X P_z$ for the distinct spectral projections of $U$. Suppose conjugation by a unitary $\tau$ exchanges $O,E$ and exchanges anti-Hermitian $A_o,A_e$. Assume each $A_\ell$ is a sum of a matrix commuting with $O$ and one commuting with $E$. Perturb the layers on the right by $I+tA_\ell+O(t^2)$. In $U(t)=(I-itW)U+O(t^2)$ one has
$$\mathcal P(W)= i\mathcal P(A_o+A_e)=\tau\mathcal P(W)\tau^*.$$
In particular the translation-odd part of $W$ has no matrix element within a degenerate eigenvalue block.

## Why it works

CHECKED. Expansion gives $W=i(OA_o O+UA_eU^*)$. Since $E=U^*O=OU$, conjugating by either layer gives the same pinched result. On a term commuting with either one it therefore gives the original pinching. Translation sends $U$ to $U^*$, which has the same spectral blocks. This proves the formula including all degeneracies.

## Limits

No conclusion for second order, or for almost resonant blocks. A shift alone does not justify the step $E=OU$. I did not check numerical claims on decay times.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Ordinary positive transfer factors are not involutions. A positive involution is the identity, so this direct implementation fails.
