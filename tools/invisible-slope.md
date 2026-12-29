---
name: Fixing finitely many integrals while changing a local slope
does: A small oscillatory polynomial changes a prescribed derivative by order one while fixed correction directions restore exact observations.
use_when: A finite set of smooth readouts appears to determine a density at a point despite no common range cutoff.
kind: counterexample
field: Quantum inverse problems
status: proved
checked: CHECKED by Codex by the derivative norm bound and the full-rank correction argument
source: https://doi.org/10.5281/zenodo.25655908 §3.1 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. Let 0<d<1 and η>0. For any finite family of smooth real functions f_j on [−2,2] and any |a|<d, there is an odd real polynomial g, g(1)=1, g′(0)=1+a, 1−d≤g′≤1+d, 2‖g−id‖∞≤η, with
\[
 \int_0^\pi f_j(2g(\cos k))\,dk=\int_0^\pi f_j(2\cos k)\,dk .
\]
In g(cos k)=Σ t_l cos(lk), one may require Σ l|t_l−1_{l=1}|≤d. Thus even translation-invariant finite-range dispersions need not have their normalized local density 1/g′(0) determined by these data.

## Why it works

CHECKED. Start with x+u_m(x) for odd m≥3, u_m=a(−1)^{(m−1)/2}(1−x²)T_m(x)/m. The perturbation vanishes at the endpoints, has derivative a at zero and norm ≤|a|/m. In angular coordinates its derivative is a signed multiple of sin k sin(mk)−(2/m)cos k cos(mk), bounded by one times |a|. The three Fourier modes m,m±2 give weighted cost |a|.

Drop odd parts and dependencies modulo constants from the observations. At the identity the derivatives in directions P=x³(1−x²)Q(x²) are independent. Indeed a vanishing combination pairs an odd derivative with all these P in the arcsine measure. Polynomial density forces that derivative to vanish in the interior. Fix finitely many directions giving a square invertible Jacobian. The implicit function theorem with continuous background function as parameter gives corrections tending to zero, leaving the slope at zero exactly unchanged. Extend f smoothly just outside the interval for this local argument. The strict slack absorbs both norm costs.

## Limits

Hopping ranges can grow without bound. A uniform tail modulus for first derivatives precludes the fixed slope change at vanishing sup norm. This concerns the local density, separate from dc conductivity.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. A finite Wilson action is prescribed and the freedom to change the microscopic dispersion is absent. For surrogate effective actions check whether a common derivative modulus survives the cutoff.
