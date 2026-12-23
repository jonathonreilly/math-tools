---
name: Derivative-free radial spin-two projection
does: Cancel vacuum, scalar and null contributions to isolate a positive spin-two transform.
use_when: Separated Euclidean stress correlations are available but differentiated observables are costly.
kind: algebraic
field: Mathematical physics
status: proved
checked: none
source: [radial stress](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/radial-stress.tex) §§1–3, algebraic projection lemma [2026-12-19 L465](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L465)
found: 2026-12-19
---

## Statement

Assume a symmetric conserved Hermitian stress in a positive Poincaré vacuum representation with simple vacuum, forward spectrum, tempered positive two-point measure and rotation-covariant Euclidean continuation at distinct points. Use Euclidean tensor indices with Wick factors $T_{00}\mapsto-T_{00},T_{0i}\mapsto\pm iT_{0i}$. For orthogonal unit $n,e$, $r>0$, set $Z_{ab}=\sum_c\langle T_{ac}(rn)T_{bc}(0)\rangle-\langle T_{ab}(rn)\operatorname{tr}T(0)\rangle/3$. Then $(ee^\top-nn^\top):Z=\frac5{12\pi^2}\int_{(0,\infty)}\frac{d\rho_2(\sigma)}{\sigma}\int_{\sqrt\sigma}^\infty e^{-rE} k(\sigma+4k^2/3)dE$, $k=\sqrt{E^2-\sigma}$, with $\rho_2$ the rest-frame traceless symmetric projector weight in shell normalization $d^3p/((2\pi)^3 2E)$.

## Why it works

For $q=(iE,p)$, $P=\sigma I+qq^\top$ satisfies $P^2=\sigma P,\operatorname{tr}P=3\sigma$. The trace subtraction cancels the scalar projector, the traceless part contracts to $5P/(3\sigma)$, and null polarization $q^{\otimes4}$ contracts to zero. The radial difference erases an isotropic vacuum term.

## Limits

Only separated points are covered. The detector can miss an independent sector. Translation charges must act on a total family for the source's physical inference.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. A measurement can use two time planes with displacement $(d,\sqrt{r^2-d^2},0,0)$ and transverse $e$. The scan supplied neither a low-frequency bound nor the required Ward identity.
