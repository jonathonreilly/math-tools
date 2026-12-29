---
name: Charging invisible dimensions in sector trace identities
does: Rule out two-body response data even when poles account for only part of neighboring charge sectors.
use_when: A fixed-body Hamiltonian has few sector trace parameters but many observable residue ranks.
kind: bound
field: Fermionic spectroscopy
status: proved
checked: CHECKED by Codex by determinant counts, trace elimination and the full-sector endpoint signs. No explicit physical violation table verified.
source: https://hexagonmath.org/2612.07514v1 — Two-body constraint section, rank-defect theorem and CAR appendix · [TeX 20](../work/20.txt) line 110
found: 2026-12-27
---

## Statement

PROVED. On eight complex canonical fermion modes take a Hermitian number-preserving scalar plus one- and two-body Hamiltonian (at most two creators and two annihilators). Require a unique full-Fock ground \(\psi\) at charge four, one-body covariance \(I/2\), and every excitation energy at least \(\Delta\ge0\). For addition and removal, project the eight columns \(c_i^*\psi,c_i\psi\) respectively onto each distinct adjacent-sector energy \(E_0+e\). Write \(R_e^\pm\) for their Grams, \(r_\pm=\sum_e\mathrm{rank}R_e^\pm,\ L_\pm=\sum_e e\,\mathrm{rank}R_e^\pm,\ S=\sum_{\pm,e}e\,\mathrm{tr}R_e^\pm\). Then for \((a,b)=(9,5),(5,9)\),
\[
210S\ge aL_++bL_-+\Delta(840-ar_+-br_-).
\]

## Why it works

Let \(h,v\) be traces of the one-body and antisymmetric pair coefficient matrices, \(u=E_0-\text{scalar}\). CHECKED. Sectors 3 and 5 have dimension 56 and traces above ground \(t_3=21h+6v-56u,\ t_5=35h+20v-56u\) by counting occupied singles and pairs. The paper contracts \(\sum_i(c_iHc_i^*+c_i^*Hc_i)\), obtaining \(S=2h+v-4u\) using balance. Thus \(210S-9t_5-5t_3=-56u\) and \(210S-5t_5-9t_3=56(h+v-u)\). Both are at least \(56\Delta\) by the empty and filled sectors. Bound \(t_{5,3}\) below by the visible rank cost plus \(\Delta\) per remaining dimension.

## Limits

Merge coincident poles. Rank is discontinuous for weak poles. The trace moment uses positive energies on both sides. A ground state only within one charge sector need not pass the endpoint argument.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. Try eliminating a small number of bare coefficients using electric-sector traces in a finite representation cutoff. Reject if high-spin boundary corrections or sector dimensions diverge. Setting the unknown gap to zero gives no positive lower bound on it.
