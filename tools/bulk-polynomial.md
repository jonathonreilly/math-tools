---
name: Subtracting a spectral polynomial to isolate wall defects
does: Remove a block-preserving part of an extended hopping term and locate the remaining interaction by parity.
use_when: A squared finite-range operator is an affine nearest-neighbor shift with opposite signs in adjacent bulks.
kind: algebraic
field: Spectral theory of tight-binding chains
status: proved
checked: CHECKED by Codex by hand for the homogeneous symbol, parity and commutator. No numerical pole or Lean replay.
source: https://doi.org/10.5281/zenodo.25656967 §§2–4, pp. 2–3, Thm 1 and Prop. 1
found: 2026-12-26
---

## Statement

PROVED algebraic part. On \(\ell^2(\mathbb Z;\mathbb C^2)\) let \(H_{ii}=m\sigma_x,\ H_{i,i+1}=s_i\sigma_x-d i\sigma_y\), reverse by adjoint, other blocks zero, with real nonzero m,d and real bounded \(s_i\). Here i before the Pauli matrix denotes the imaginary unit. In a homogeneous region \(s_i=\epsilon d,\epsilon=\pm1\), write \(S\) for the unit shift, \(W_r=(S^r+S^{-r})I_2,\ X=(H^2-(m^2+4d^2)I)/(2md)\). For integral \(r\ge1\) on rows whose full \(2r\)-step neighborhood lies there,
\[
 W_r-2T_r(X/2)=(1-\epsilon^r) W_r .
\]
The subtracted polynomial preserves every reducing subspace of H. Thus for even r all residual rows lie in wall strips in a piecewise homogeneous chain.

## Why it works

CHECKED. The homogeneous off-diagonal block squares to zero, its anticommutator with the onsite block is \(2ms_i I\), and the diagonal of the square is \((m^2+4d^2)I\). Hence \(X=\epsilon(S+S^{-1})I_2\) there. Chebyshev recurrence gives the claimed shift powers. The paper takes positive-sign leads, negative-sign cavity, zero wall bonds in s. A separate cancellation survives arbitrary s at range one. With \(\Sigma_x\) acting by \(\sigma_x\) at each cell, \([H,\Sigma_x]\) has forward block \(-2d\sigma_z=2id(i\sigma_z)\). Thus the hopping with forward block \(i\sigma_z\) is an infinitesimal unitary change and its equal-energy matrix elements vanish where defined.

## Limits

The strip width here is a safe bound. For short cavities there may be no interior. ARGUED from finite numerical grids in the paper are the general linewidth powers. Neither the parity identity nor the scoped Lean arithmetic proves them. The odd-range example on p. 4 cautions against a universal quadratic rule.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no use seen. A nonlocal Wilson kernel need not admit an exact finite-range polynomial agreement on either side of a cut.
