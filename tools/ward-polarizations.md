---
name: Eliminating unknown diagonal blocks by rotation charges
does: Derive a simultaneous quadratic bound on interference amplitudes from two fixed angular moments of a positive detector.
use_when: Ward identities fix the average and first harmonic while the diagonal three-point data are unknown.
kind: bound
field: Conformal field theory
status: proved
checked: Codex checked the charge selection, normalized matrix inequality and four-dimensional trace polarization
source: https://arxiv.org/pdf/2612.35609v1 §2 equations (2.26)–(2.27), §§3.1–3.1.1 equations (3.18)–(3.19), §4.1
found: 2026-12-26
---

## Statement

PROVED (normalized subsystem). Let $E(\theta)\succeq0$ be a continuous Hermitian matrix on a circle, covariant by $E(\theta)=U_\theta E(0)U_\theta^*$ with $U_\theta$ acting by integer rotation charges. In an orthonormal family of auxiliary states of charges in $\{m,m+1\}$ suppose the zeroth Fourier block of $E$ is the identity and both first Fourier blocks vanish. For any other finite list of probe states with matrix $A$ at zero and interference columns $b_j=(\langle p_i,E(0)u_j\rangle)_i$ against the auxiliaries, one has
\[
 \sum_j b_jb_j^*\preceq A .
\]
A positive diagonal zeroth block is handled by dividing each column by the square root of that diagonal entry. A zero entry forces zero interference.

## Why it works

CHECKED. Every auxiliary matrix element has precisely one possible harmonic, its charge difference. The moment conditions therefore determine the entire auxiliary block pointwise. Minimize the positive quadratic form over all auxiliary coefficients to subtract the outer products at once. In the source the integrated energy detector gives momentum. In the rest frame its time component fixes the mean and its spatial components kill first harmonics, including cross terms between orthogonal primaries.

In four spacetime dimensions, at a fixed detector direction the stabilizing rotation makes distinct magnetic weights orthogonal for the detector. An equal-modulus sum with coefficients of modulus one over all weights of a spin multiplet has diagonal value equal to the trace. Covariance makes the trace independent of direction, hence fixed by its average. This keeps the interference with a probe coherent.

## Limits

A second harmonic can survive for charges two apart. Positivity of the ordinary energy detector is a CITED physical input. Positivity of a higher-spin detector has extra leading-trajectory requirements. I did not reproduce the transform coefficients, ancillary files or numerical semidefinite bounds.

## Tried on

- Conformal bootstrap (2026-12-26) · PROVED application to summed spin-four couplings, (3.18). A higher angular moment would be needed to enlarge this particular charge block.
- Yang–Mills (2026-12-26) · ARGUED. Untested for a family of translated positive seam operators. The first check is a vanishing first harmonic in the relevant sector. Translation invariance of the averaged partition alone gives no such operator identity.
