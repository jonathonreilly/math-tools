---
name: Two smoothing radii for a limiting energy identity
does: Recover a bilinear identity when the defect times the derivative stays of order one.
use_when: Smoothing at scale r costs 1/r and the residual is only O(r).
kind: comparison
field: Geodesic flows and kinetic equations
status: proved
checked: CHECKED both iterated limits and the failure of the diagonal estimate (assistant)
source: https://mathpreprints.org/NSHZH.SBZND/v1.pdf Proposition 4.3, (4.2), pp. 24–25
found: 2026-12-26
---

## Statement

PROVED in the flat-flow setting. CHECKED abstract version. Work over real Hilbert spaces (or take real parts). Suppose $u_n\rightharpoonup u$, $d_n\rightharpoonup d$, $r_n\downarrow0$, $\|a_n\|,\|b_n\|\le Cr_n$, and
$$2\langle d_n,d_j\rangle=B_{nj}+\langle a_n,l_j\rangle+\langle T_j u_n,b_j\rangle.$$
Here $l_j$ is fixed for each $j$, $T_j$ is bounded linear, $r_jT_jx\to0$ strongly for every fixed $x$, and $\lim_j\lim_n B_{nj}=B$. Then $2\|d\|^2=B$. No convergence of $\|d_n\|$ is asserted.

## Why it works

CHECKED. Send $n$ to infinity at fixed $j$. The first error vanishes and the second becomes $\langle T_j u,b_j\rangle$, bounded by $C\|r_jT_j u\|$. Now send $j$ to infinity. For a mollified derivative one proves the fixed-vector limit first on smooth vectors and extends by $\sup_j r_j\|T_j\|<\infty$. In the paper self-adjoint smoothing moves the derivative to that side. Summable mode remainders pass one index at a time.

## Limits

On the diagonal $T_j=r_j^{-1}P_j$ for the $j$th coordinate projection in $\ell^2$, $u_j=e_j$, $b_j=r_je_j$ gives error one despite the fixed-vector limit. A one-scale inequality need not polarize. I did not audit the full Pestov identity or the singular-set estimates.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. For a polarized transfer or Ward identity use two smear radii on the same theory and move one derivative onto the coarser test. Kill it if the mixed identity has a contact term depending on the ratio of radii without an iterated limit. This controls passage to a limit, with no contraction supplied.
