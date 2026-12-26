---
name: Marked occupation recursion after number projection
does: Compute a rare count probability and its conditional spatial density without enumerating configurations.
use_when: A number-conserving Gaussian state is measured in a region but densities are requested in the site basis.
kind: counting
field: Quantum statistical mechanics
status: proved
checked: CHECKED by extracting a marked coefficient and summing the resulting site densities.
source: https://arxiv.org/pdf/2612.39868v1 Appendix B (B1)–(B6), PDF pp. 34–35
found: 2026-12-26
---

## Statement

PROVED. Restrict a number-conserving fermionic Gaussian state to $n$ sites. Let its one-particle density matrix have eigenvalues $0\le p_i\le1$ and normalized orthogonal eigenmodes with site weights $w_{ij}=|U_{ij}|^2$. For a measured count $q$ of positive probability, start $P_0(r)=1_{r=0},D_0(r)=0$. For site $j$, update for $i=1,\ldots,n$,
$$P_i(r)=(1-p_i)P_{i-1}(r)+p_iP_{i-1}(r-1),$$
$$D_i(r)=(1-p_i)D_{i-1}(r)+p_i[D_{i-1}(r-1)+w_{ij}P_{i-1}(r-1)].$$
Use zero outside $0\le r\le i$. The exact probability is $P_n(q)$ and the conditional site occupancy is $D_n(q)/P_n(q)$. Work per site is $O(n(q+1))$ after diagonalization, using two rows.

## Why it works

CITED Gaussian factorization gives independent Bernoulli occupations in the eigenbasis. Number projection keeps the matrix diagonal there. CHECKED. Differentiate $\prod_i(1-p_i+p_i z e^{s w_{ij}})$ once at $s=0$ and take the $z^q$ coefficient. This gives the marked recursion. Summing over sites replaces the insertion by the total number, hence $\sum_j D_{n,j}(q)=qP_n(q)$. No division by individual mode odds is needed.

## Limits

A general projected state is no longer Gaussian. The input factorization, not just the one-particle spectrum, is required. The hydrodynamic scaling in §III is ARGUED and the interacting Monte Carlo in §§IV–V is empirical. I did not verify ergodicity or numerical profiles.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. A neutral-sector projection would need a comparable positive factorization by independent modes. Test one pair of shared-link occupations for a connected term. Gauge constraints couple them, so no free-fermion recursion has been established.
