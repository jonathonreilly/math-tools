---
name: Untwisting shuffle identities without changing insertion relations
does: Transfer relations between ordered nested products by one exponential on all external slots.
use_when: Commuting derivations act on inputs and dually on outputs, but a deformation breaks ordinary shuffle symmetry.
kind: algebraic
field: Homotopy algebras
status: proved
checked: CHECKED the insertion argument and sign reversal for one swapped pair by hand.
source: https://arxiv.org/pdf/2612.39813v1 §§4.1–4.3 (4.5), (4.19)–(4.23) and Appendix D
found: 2026-12-26
---

## Statement

PROVED. Work formally in $\lambda$ over characteristic zero. On a graded space take commuting even operators $t_a$ and multilinear $m_n$ equivariant for each $t_a$ (acting on the output equals summing its actions on inputs). Put $r_{ij}=\sum c^{ab}t_a^{(i)}t_b^{(j)}$ for fixed skew coefficients, $J_n=\exp(\lambda\sum_{i<j}r_{ij})$, $m'_n=m_nJ_n$. Any linear identity among planar iterated compositions with the same ordered inputs survives. In particular this preserves the Stasheff relations. If $m_n S=0$ for a signed shuffle sum $S$ then $m'_n J_n^{-1} S J_n=0$.

## Why it works

CHECKED. For a single insertion the inner exponential covers internal pairs. Equivariance expands pairs incident on the inserted output into all cross pairs. Remaining pairs occur once in the outer exponential. All exponents commute, giving the same $J$ on every tree. For adjacent flip $P_{ij}$ the modified flip is $J_n^{-1}P_{ij}J_n=e^{-2\lambda r_{ij}}P_{ij}$. In the paper one works at zero deformation first. Appendix D pairs diagrams by moving an eligible end module letter across the cut, preserving its projected order and integral while reversing the sign. Restore the ordered twist only afterwards.

## Limits

A permutation changes the exponent. Ordinary shuffle vanishing at nonzero parameter does not follow. No analytic convergence assertion. The full diagram enumeration in Appendix D was not checked.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Test the candidate twist on a single shared link. Left infinitesimal rotations on SU(2) do not commute, so the pair factorization fails there. No gap application.
