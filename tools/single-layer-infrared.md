---
name: Infrared domination confined to one layer
does: Bound a layer correlation form with only its own couplings and a vanishing magnetization.
use_when: Translation and reflection symmetry hold in the horizontal directions only.
kind: bound
field: Statistical mechanics
status: proved
checked: Codex checked the reflection maximizer, Fourier factor and zero mode
source: https://hexagonmath.org/2612.08039v1 §1 Green function theorem and §3 The infrared bound in one layer
found: 2026-12-26
---

## Statement

**PROVED** On \(\mathbb Z^k\times I\), \(k\ge3,\ I=\mathbb Z\) or \(\mathbb N_0\), take the nearest-neighbor zero-field Ising law with exponent \(\sum J_{xy}\sigma_x\sigma_y\). Finite nonnegative couplings are invariant under horizontal translations. At height \(h\) suppose \(j=\min_i J_{h,i}>0\) over horizontal directions and \(\langle\sigma_{(0,h)}\rangle^+=0\) in the plus state. For nonnegative finitely supported \(v\) on the layer, the infinite free state satisfies
\[
 \left\langle\left(\sum_t v_t\sigma_{(t,h)}\right)^2\right\rangle^{\rm free}
 \le \int_{[-\pi,\pi]^k}\frac{|\sum_t v_te^{ip\cdot t}|^2}
 {2\sum_i J_{h,i}(1-\cos p_i)}\,\frac{dp}{(2\pi)^k}.
\]
For uniform weights on a side \(r\) cube the bound is \(C_k/(jr^{k-2})\).

## Why it works

**CHECKED** Periodize only horizontally at even side \(L\). Shift only the horizontal spin differences on the chosen layer by differences of \(u\) in their negative quadratic energy. Reflection cuts no vertical edges. Gaussian Fourier factorization and Cauchy–Schwarz bound the squared shifted partition function by its two reflected copies. A maximizer modulo constants exists by coercivity. Reflect across a nonconstant edge and copy the half with fewer internal nonconstant edges to reduce their total, forcing the minimal such maximizer to be constant. Differentiating twice on sine and cosine gives \(L^k/E(p)\) for nonzero modes with \(E\) the displayed denominator.

**CITED** Griffiths inequalities allow pinning plus spins outside two separated boxes. Their product of plus magnetizations bounds the distant two-point function, so the zero-mode average vanishes. The remaining singularity integrates like \(\int_0^1 r^{k-3}dr\). Nonnegative weights allow comparison from free finite boxes.

## Limits

No assumption bounds the other layers away from zero. No mass follows from the massless denominator. I did not verify the external free/plus identification used for state continuity.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A time-slice reflection bound could control nonzero spatial modes. The discarded zero mode requires a separate estimate and a photon also obeys a massless bound. Fails as a gap test.
- **ARGUED** Continuity for layered Ising in three dimensions. The horizontal integral diverges logarithmically at \(k=2\).
