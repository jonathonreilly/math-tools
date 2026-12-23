---
name: Swapped Gaussian rectangles expose skew area
does: Recover a Hilbert–Schmidt bound on a skew twist in the presence of unknown measurable phases.
use_when: Two independent directions enter the same nuisance phase only through their sum.
kind: rigidity
field: Harmonic analysis
status: proved
checked: Codex derived the determinant and explicit constants for the isolated rectangle
source: https://hexagonmath.org/2612.05871v1 §4.1, exchange of two increments
found: 2026-12-22
---

## Statement

PROVED (isolated step). Let $U,V$ be independent standard Gaussian vectors in $\mathbb R^d$, independent of $R$. Suppose
\[
 F=a_R(U)b_R(V)c_R(U+V)\exp(i\lambda^2 U^t M V)
\]
with measurable unit-modulus factors, fixed real $M^t=-M$, $\lambda>0$. Write $\delta=E|1-F|^2$. Then
\[
 1-32\delta\le\det(I+16\lambda^4 M^t M)^{-1/2}.
\]
For $\delta<1/32$, $\|M\|_{HS}^2\le((1-32\delta)^{-2}-1)/(16\lambda^4)$.

## Why it works

CHECKED. Hold $R$ fixed. Multiply the four corner values at $(U,U')\times(V,V')$ using independent copies and conjugating the off-diagonal. The one-input phases vanish. The resulting product has $L^2$ distance at most $4\sqrt\delta$ from one. Swap the two pairs. The sum phase product stays fixed while the area changes sign. Divide to get $\exp(2i\lambda^2(U-U')^t M(V-V'))$ within $8\sqrt\delta$. The characteristic function conditional on $V-V'$ is $\exp(-4\lambda^4|M(V-V')|^2)$. Integrating the variance-two Gaussian gives the determinant. Use $\det(I+A)\ge1+\mathrm{tr}\,A$ for $A\ge0$.

## Limits

The cost is $\lambda^{-4}$ in squared norm. On the sum constraint the paper inserts directions $e_i-e_j,e_i-e_\ell$ via covariance subtraction. A vanishing minimum covariance makes this expensive. I did not check the Weyl trace Hessian or the global stability argument.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · Open. On a weak-field block try the phase of a commutator against a fixed colour vector. Its bilinear term changes sign under exchange and vanishes in an abelian Lie algebra. First measure the algebraic remainder from ordered multiplication in the same rectangle. Reject if it is of the same order as the area or if only the real trace is available. A common scalar phase and a cutoff-uniform covariance reserve still need proof.
- CHECKED · [staple-commutator](staple-commutator.md) instead calculates the exact group word $UV(VU)^{-1}$ under a particular conditional law. Passing from that word to the transfer remains open.
