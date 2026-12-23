---
name: "Shifted Helmholtz weights for the Knabe criterion"
does: "Turn a uniform open-box gap above an explicit inverse-square threshold into a periodic gap."
use_when: "A frustration-free Hamiltonian is a sum of bond projections with disjoint-bond commutation."
kind: "decay-and-gaps"
field: "Quantum many-body theory"
status: "proved"
checked: "Scan author checked the overlap conditions, difference equation and four-dimensional leading constant. Authors report Lean checks, not rerun here."
source: "Tan, Zhang and Liao, https://arxiv.org/pdf/2612.35848#page=2, Theorem 2, §IV A and Appendix A."
found: 2026-12-23
---

## Statement

Let $D\ge2$, $K=D+5$, $4K\le\ell<L/2$. On a torus of side $L$ in dimension $D$ let a finite-dimensional Hamiltonian be the sum over nearest-neighbour bonds of orthogonal projections killing a common nonzero vector. Assume disjoint bonds commute. Suppose every box of $\ell+1$ sites in each direction has all positive eigenvalues of the sum over its internal bonds at least $\gamma_\ell>0$. Set $U_D=e(D+5)^3/[2(D+3)^2]$ and $T=U_D(1+18K/\ell)e^{(D-1)/\ell}/\ell^2$. If $\gamma_\ell>T$, the positive gap on the torus, when present, is at least $e^{-1-(D-1)/\ell}(\gamma_\ell-T)$.

## Why it works

Use bond weights $c_j=1-(r^{j+1}+r^{\ell-j})/(1+r^{\ell+1})$ for $0\le j<\ell$, $r=\ell/(\ell+K)$, with zero exterior weights. Multiply by $d_i=(c_{i-1}+c_i)/2+z$ in each transverse direction. With $Q_u=\sum u_i^2$, $A_u=\sum u_i u_{i+1}$ choose the first positive shift where $\max(A_c Q_d,Q_c A_d)=(\sum c_i d_i)^2$. This balances translated pair weights. Positivity of disjoint products then leaves only a collinear anticommutator cost and a diagonal correction.

## Limits

A gap above a ground space does not prove uniqueness. The theorem needs the same graph of commutations and an open-box bound, including any frozen exterior.

## Tried on

- Yang–Mills mass gap (2026-12-23). Failed for the immediate link indexing. Opposite links of a Wilson plaquette share a conditional interaction despite disjoint endpoints. Test a regrouping before computing any small-box gap.
