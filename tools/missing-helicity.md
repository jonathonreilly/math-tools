---
name: Missing helicity from the rank of the full stress
does: Forces individual Maxwell fields to be Coulomb from spherical symmetry of their summed stress.
use_when: A sum of positive Gram matrices has fewer generators than symmetry sectors and the missing sector can vary.
kind: rigidity
field: Geometric field equations
status: proved
checked: CHECKED by Codex by hand for diagonalization, the switching argument and closure on a sphere. Coupled existence not replayed.
source: https://doi.org/10.5281/zenodo.25644748 §§1–3 pp. 1–4, Theorem 1
found: 2026-12-28
---

## Statement

**PROVED.** On an oriented four-dimensional region with metric $g_B+r^2\gamma_{S^2}$, connected oriented Lorentzian base of dimension two, $r>0$ depending on the base, and complete round two-sphere fibers, take one or two smooth globally labelled real source-free Maxwell two-forms. If the sum of their equal positive normalization stresses is rotation invariant then each is
$Q_jr^{-2}\mathrm{vol}_{g_B}+P_j\mathrm{vol}_\gamma$
with constant charges. Smooth extension through a regular center forces both charges to vanish. Three fields suffice for non-Coulomb examples.

## Why it works

**CHECKED.** In a radial frame the real spatial stress and energy recover the real part of $H=\sum (E_j+iB_j)(E_j+iB_j)^*$, and the flux recovers its imaginary part. Radial and two circular modes diagonalize $H$. Its rank is at most two. Each diagonal entry depends only on the base. The three closed zero sets cover the base and their interiors have dense union. Positivity kills the same component of every field on each such interior.

In null coordinates the self-dual field has radial coefficient $q$ and oppositely chiral angular one-forms $\alpha,\beta$. Closure makes their angular exterior derivatives proportional to the two derivatives of $r^2q$, times sphere area. If $q=0$, both forms are closed, hence co-closed by chirality, hence zero. If one form vanishes, the two-base-leg equation makes the angular differential of $q$ chiral. Compactness forces angular constancy, and integration kills both derivatives of $r^2q$. Continuity finishes across switches.

**PROVED** for attainment using **CITED** local Cauchy theory. Take the three coordinate functions $Y_i$ on the unit sphere and potentials $\psi(r)*_\gamma dY_i$ for a small annular bump on time-symmetric data with zero electric field. The sum is equivariant under constant label rotations. In $dr^2/(1-2\mu/r)+r^2\gamma$ solve $\mu'=\kappa(\psi^2/r^2+(1-2\mu/r)(\psi')^2/2)$ from zero. Small amplitude keeps the denominator positive.

## Limits

**CHECKED.** A patch admits nonconstant holomorphic functions. Energy density alone loses the circular decomposition. A varying internal gauge frame changes the closure equation.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED, failed directly.** Three SU(2) color components already allow full rank, and covariant differentiation couples them. Test full rank before invoking a missing mode.
