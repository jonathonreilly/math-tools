---
name: Reading a running coupling from a pinned torus coefficient
does: Identifies a cumulative drift by computing the first nonextensive coefficient before and after exact blocking.
use_when: Volume terms cancel between two tori and a removed zero mode leaves a known power of the coupling.
kind: multiscale
field: Nonlinear sigma models
status: proved
checked: CHECKED by the reader for the finite-volume algebra and the required order of limits.
source: https://github.com/david44hello/paper_one_loop_mass_gap_2d_principal_chiral_models/blob/963aec77aed55fe6f1dec7e6d8babb24d2b82cf4/one_loop_mass_gap_2d_principal_chiral_models_v3.pdf §4 pp. 15–16, Lemma 4.1 and Proposition 4.2, Appendix C
found: 2026-12-26
---

## Statement

PROVED (coefficient comparison). For integer $L>1$, fixed integer $m\ge4$, $n=mL^s$, let $A(n)$ be the coefficient of $\beta^{-1}$ in $\log Z_\beta(n)$ at fixed $n$. Suppose
\[
A(n)=C_\rho n^2(1-n^{-2})^2/4-dc_G G_n(0)/8,\quad
G_n(0)=(2\pi)^{-1}\log n+O(1),
\]
also at $2n$, where $d>0$ is target dimension. Suppose exact normalized blocking gives the same coefficients with all extensive terms cancelling in $4A(n)-A(2n)$, remaining terms bounded uniformly in $s$ apart from powers $-d(m^2-1)/2$ and $-d(4m^2-1)/2$ of a common $\beta+B_s+O_s(\beta^{-1})$ in the two partition functions. Then $B_s=-s c_G\log L/(8\pi)+O_{L,m}(1)$.

## Why it works

CHECKED. The first geometric difference is $-3/2+15/(16n^2)$ before multiplying by $C_\rho$. The Green term leaves $-3dc_G\log n/(16\pi)+O(1)$. The pinned Gaussian powers combine to $3d/2$, so their order-one inverse-coupling coefficient is $3dB_s/2$. Equate and only then vary $s$. The source pins one terminal spin by symmetry and evaluates the quartic action and the Haar correction with this convention.

## Limits

The nonextensive remainder at coefficient level must be uniform. No joint limit of the asymptotic expansions is justified by this calculation. I did not audit the full block induction, external Gaussian estimates or Appendix C's uniform remainder.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open as a check on a proposed four-dimensional blocking. At fixed side compute the surviving log power in $16\log Z(D)-\log Z(2D)$ **including flat holonomies**. A tree gauge leaves commuting torus holonomies, so the isolated minimizer argument fails immediately. Even a successful calculation would identify drift, without bounding the physical-size defect.
