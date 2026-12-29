---
name: Completing a fermionic response with visible spectator modes
does: Realize prescribed matrix residues after adding modes whose entire response is specified and separately realizable.
use_when: Purifying a covariance would introduce extra physical response channels that cannot be discarded.
kind: construction
field: Many-body realization
status: proved
checked: CHECKED by Codex on code distances, charge separation and Gram orientation. No finite-range compiler verification.
source: https://hexagonmath.org/2612.07514v1 — Section on complete atomic stabilization, stable realization theorem · [TeX 20](../work/20.txt) line 280
found: 2026-12-27
---

## Statement

PROVED. For a finite list of positive pole energies \(e\) on each sign with positive semidefinite \(n\times n\) residues \(R_e^\pm\) summing jointly to \(I\), put \(C=\sum R_e^-\) and \(g(z)=\sum R_e^+/(z-e)+\sum R_e^-/(z+e)\). If \(\mathrm{tr}C=q\) is integral, then for any \(E_\pm>0\) and sufficiently large multiple \(m\) of eight, \(g\oplus b_m\) is the full one-particle response of a finite number-preserving Hamiltonian with unique ground, with \(b_m=I_m/(2(z-E_+))+I_m/(2(z+E_-))\) itself independently realizable. Body order is unrestricted.

## Why it works

Diagonalize \(C\). Its diagonal is a convex mixture of weight-\(q\) bit strings by the hypersimplex description. Purify their determinants with orthogonal tensor labels. Per eight modes use the two equal superpositions of a string and its complement starting from \(11110000\) and \(11001100\). CHECKED. All four are separated by at least four bits, so one-body off-diagonal transitions vanish inside the code, and each occupation compresses to \(I/2\). Fixed charges kill system-label cross terms. Rotate back.

Factor the addition residues and the transposed removal residues including spectators. Their stacked Grams are precisely those of creation and annihilation columns on the purified state. Identify the spans isometrically, extend into the charge \(q+m/2\pm1\) sectors, and assign the prescribed energies on factor blocks. Sector dimensions grow exponentially against linear row cost. Penalize all unused states except the ground. One code label with constant adjacent energies realizes the spectator alone.

## Limits

Independent atoms cannot correct fractional trace, since each has integral charge. The construction changes the physical mode count.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. Additional degrees of freedom and freely assigned energies would change the theory.
