---
name: Rotating a special Lagrangian by a vanishing period class
does: Promotes cohomological vanishing of one Kähler form to a holomorphic Lagrangian after rotation.
use_when: A torus moves around a monodromy loop with its parametrization intact and has a calibrated representative.
kind: rigidity
field: Hyperkähler geometry
status: proved
checked: Reader checked the restriction identity, equality of the two volume bounds and the quaternionic sign. The existence and isotopy of the perturbed torus were not verified.
source: §5, rotation criterion and restriction https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Strong-Hyperkahler-SYZ-Conjecture-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Strong-Hyperkahler-SYZ-Conjecture-September-23-2026/build/sections/rotation.tex#L70-L201)
found: 2026-12-26
---

## Statement

PROVED · On a real \(4n\)-dimensional hyperkähler manifold \((Y,g,I,J,K)\), \(IJ=K\), let \(i:T\hookrightarrow Y\) be compact connected oriented without boundary, embedded and special Lagrangian for \(I\) with constant phase for \(\Omega_I=(\omega_J+i\omega_K)^n/n!\). If \(i^*[\omega_K]=0\) in \(H^2(T,\mathbb R)\), then \(T\) is complex of dimension \(n\) for \(J\) and Lagrangian for \(\omega_K+i\omega_I\). If diffeomorphic to a real torus it is a complex torus.

## Why it works

CHECKED · Stokes removes every term with \(\omega_K\) in the period. CITED · Calibration and the pointwise Wirtinger inequality give
\[
\operatorname{vol}(T)=|\int_T\Omega_I|=|\int_T\omega_J^n/n!|
\le\int_T|i^*\omega_J^n/n!|\le\operatorname{vol}(T).
\]
The continuous nonnegative deficit vanishes everywhere. Thus every tangent plane is \(J\)-invariant and \(\omega_K(u,v)=\omega_I(Ju,v)=0\) on it. PROVED · For a real torus the Albanese map induces an integral cohomology isomorphism by exterior powers, hence has degree one. By surjectivity on real degree two, the class of a Kähler form on \(T\) is pulled back from a cohomology class on the Albanese. A positive-dimensional fiber would give zero integral of its top power on an irreducible component of that fiber, contradicting positivity. Thus the map is finite and an isomorphism.

CHECKED · To supply the vanishing, exhibit a family of embeddings of a fixed parameter manifold around a loop returning to the same parametrized map. Restriction then kills \(\operatorname{im}(M-1)\) on cohomology for monodromy \(M\). It still does so for an isotopic embedding. Check \([\omega_K]\in\operatorname{im}(M-1)\) on the chosen fiber.

## Limits

ARGUED · Returning only as an unparametrized subset can leave nontrivial monodromy on \(H^2(T)\). Equality of a single top-degree period alone does not justify the degree-two vanishing. Without calibration the volume comparison need not be sharp.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A topological lower bound on action is saturated on special configurations. The Wilson integral samples configurations having positive deficit.
- Hyperkähler abundance (2026-12-26) · PROVED use in the source. CITED fibration and deformation results are additionally needed to return to the prescribed isotropic class.
