---
name: A trial state from the ground state with a few variables averaged out
does: From positivity of a transfer matrix, to an upper bound on the energy of any charged or excited sector at every coupling, without an expansion.
use_when: One needs an explicit upper bound on an excitation energy where the ground state is unknown and no parameter is small.
kind: bound
field: Lattice gauge theory
status: proved
checked: The proof was read line by line by Claude Opus 5.6; the bound was tested numerically on a ring of five Ising spins.
source: https://zenodo.org/records/25744995 (Theorem 2.2)
found: 2026-12-29
---

## Statement

Let $T=V^{1/2}KV^{1/2}$ with $K=K_E\otimes K_{E'}$ a product of positive kernels and $V=V_{\rm loc}V'$, where $V'$ does not depend on the variables in $E$ and $e^{-c}\le V_{\rm loc}\le e^{c}$. Let $\varphi$ be a function of the variables in $E$ with $K_E\varphi=r\,\|K_E\|\,\varphi$, $r>0$. If the state $\Psi=V_{\rm loc}^{-1/2}\varphi\,\phi$ below lies in a sector, the lowest energy in that sector above the ground state is at most $-\log r+2c$. For $SU(N)$ Wilson theory in $d\ge3$ dimensions and an adjoint static source this gives $E\le-4\log r_{\rm fund}(\beta)+2(8d-19)\beta$ for every $\beta>0$ and every spatial size $L\ge4$.

## Why it works

Take the positive ground state $\psi_0$ and set $\phi(U')^2=\int\psi_0(U_E,U')^2dU_E$. Cauchy-Schwarz in the variables of $E$ gives $\lambda_0\le e^{c}\|K_E\|\langle\phi,T'\phi\rangle$ with $T'=V'^{1/2}K_{E'}V'^{1/2}$. For $\Psi$ the factor $V_{\rm loc}$ cancels, so $\langle\Psi,T\Psi\rangle=r\|K_E\|\,\|\varphi\|^2\langle\phi,T'\phi\rangle$ and $\|\Psi\|^2\le e^{c}\|\varphi\|^2$. The unknown factor $\langle\phi,T'\phi\rangle$ drops out of the quotient.

## Limits

It bounds energies from above only. The cost $2c$ grows with the coupling, so in lattice gauge theory the bound says nothing in physical units as the spacing goes to zero.

## Tried on

- Yang-Mills mass gap (2026-12-29): not usable for the crux, which needs a lower bound on energies. The result holds in every dimension $d\ge3$ and at every coupling, so it cannot separate a theory with a gap from one without. Outcome: no use found.
