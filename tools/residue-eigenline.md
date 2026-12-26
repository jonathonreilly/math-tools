---
name: Recovering a boundary value by a Cartier eigenvector
does: Represent polar summands by matrices whose sum reads the regular value on one common line.
use_when: Terms have poles on a branch but all required sums are regular there.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex checked the local Laurent calculation and sufficient finite closure conditions.
source: "[Boundary matrices and Cartier formula](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/build/cartier.tex#L12-L96) · [Finite tests and matrix rows](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/build/cartier.tex#L147-L245)"
found: 2026-12-26
---

## Statement

PROVED, local form. In $\kappa((s))$ for finite $\kappa$ of characteristic $p$, take $q=p^u$, $u\ge1$, and a finite list of differentials $\eta_i$ of pole order $<q$. Suppose $\Omega_i=\operatorname{Tr}_{\kappa/\mathbb F_p}\operatorname{res}\eta_i$ are not all zero. Write $C_q(\sum a_j s^jds)=\sum a_{qi+q-1}^{1/q}s^i ds$. For each allowed Laurent series $f$ suppose
$$fC_q(\eta_i)=\sum_j M(f)_{ij}\eta_j,\qquad M(f)_{ij}\in\mathbb F_p.$$
Whenever $A=\sum_f b_f f$ is a finite sum with $b_f\in\mathbb F_p$, regular at zero with $A(0)=z\in\mathbb F_p$, then
$$\left(\sum_f b_f M(f)\right)\Omega=z\Omega.$$
Any row expansions work, even with dependent tests.

## Why it works

CHECKED. The index $-1$ is fixed by the extraction rule and trace is Frobenius invariant. Thus row $i$ evaluates to the traced residue of $C_q(A^q\eta_i)$, equal to that of $A^q\eta_i$. Since $A^q-z=(A-z)^q$ vanishes to order at least $q$, only $z\eta_i$ contributes. With $f=s^{-1}$ and $1-s^{-1}$ the terms separately have no regular specialization, whereas their sum acts by one.

## Limits

PROVED in the source for its curve construction via the Jacobian differential and a finite exponent box. I did not check all size and entry-computation estimates. A nonzero differential need not have nonzero traced residue. Without that test the equation is vacuous. The line may not be unique.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Characteristic-zero real Boltzmann weights lack the Frobenius order gain. Reduction modulo a prime would also lose the ordered bound.
- Border versus exact arithmetic circuit complexity (2026-12-26) · ARGUED, open. Check whether the correcting test space stays polynomial in the circuit description.
