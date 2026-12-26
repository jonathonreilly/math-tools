---
name: Residue obstruction to an ultralocal gauge slice
does: Detect a derivative of a delta distribution in every commuting local slice by summing projected residues.
use_when: A change of gauge can move the contact term between poles of a Lax matrix.
kind: rigidity
field: Hamiltonian reduction and integrable systems
status: proved
checked: Codex checked the distributional sign and the residue sum by hand.
source: https://arxiv.org/pdf/2612.41173v1, §9.3–9.4, pp. 34–36, Theorem 9.1 and Corollary 9.2
found: 2026-12-26
---

## Statement

PROVED in the paper's elliptic setting. Here is the local algebra needed. Take a nonzero Cartan space \(\mathfrak h\) with orthonormal basis \(H_a\) for a nondegenerate invariant form and projection \(P\). On a spatial circle use ultralocal orbit variables \(J_i\) (pointwise Poisson brackets times \(\delta(s-t)\)). Let
\[
PL(z)=p+\sum_i\rho(z-z_i)PJ_i,\qquad
\mu_b=\langle\sum_i PJ_i,H_b\rangle .
\]
The marked points are distinct, the translated scalar kernels have residue one at their own point and are regular at the others. \(p\) commutes with orbit coordinates. Assume a regular chart along the loop with orbit functions \(\xi_a\) satisfying \(\{\xi_a,\xi_b\}=0,\ \{\xi_a,\mu_b\}=\delta_{ab}\). Write \(\xi=\sum_a\xi_a H_a\). Assume the bare bracket has only delta terms and that reduction is computed by bracketing the dressed representatives \(\mathrm{Ad}_{e^{-\xi}}L+\partial_s\xi\) then restricting to \(\xi=0,\ \mu+\partial_s\lambda=0\), with \(\lambda\) the Cartan coordinate conjugate to \(p\). For \(w\) off the poles let \(D(z,w)\) be the Cartan tensor projection of the coefficient of \(\partial_s\delta(s-t)\). Then
\[
\sum_i\operatorname{Res}_{z=z_i}D(z,w)\,dz=\sum_a H_a\otimes H_a.
\]

## Why it works

CHECKED the projection erases Cartan conjugation. Only the two cross brackets with \(\partial\xi\) survive at derivative order. Antisymmetry cancels the minus from \(\partial_t\delta=-\partial_s\delta\), so the \(z\)-dependent term is \(\sum_{ia}\rho(z-z_i)\{\xi_a,PJ_i\}\otimes H_a\). Moving coefficients from \(t\) to \(s\) changes only delta terms. Pair the summed first component with \(H_b\) and use the conjugacy equations.

## Limits

The sum runs over marked points on the chosen cover. No global meromorphic residue theorem is used. Noncommuting slices, derivative-dependent gauges and other representatives require new calculations. I did not verify the prior homotopy transfer.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. This concerns a classical current bracket. A proposed contact-term obstruction should first be tested after smearing at disjoint times, where the displayed distribution vanishes.
