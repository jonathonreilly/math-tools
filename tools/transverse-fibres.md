---
name: Compact fibre closures from transverse mass
does: An extended transverse form gives compact analytic subvarieties with finite monodromy through almost every source point.
use_when: The source is compact up to an analytic set and the quotient target may be incomplete or have infinite volume.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for coarea normalization, the source null set and the loop argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-abelianity-conjecture-for-special-compact-Kahler-manifolds-September-23-2026/build/sections/hilbert.tex#L573-L662 (§4, compact fibres from transverse volume)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(V\) be a connected compact Kähler manifold of dimension \(d\), \(V^\circ\) the complement of a proper analytic subset. A discrete group \(I\) acts properly and effectively by holomorphic isometries on a connected Kähler \(s\)-fold \(Z\), \(s>0\). Suppose \(f:V^\circ\to Z/I\) has local holomorphic submersive lifts whose continuations have monodromy given by \(\rho:\pi_1(V)\to I\). Assume a positive closed \((1,1)\)-current on \(V\) restricts to \(c f^*\omega_Z\), \(c>0\). Through almost every point the corresponding fibre component has compact analytic closure of dimension \(d-s\) with finite \(\rho\)-image on a resolution. Hence the base dimension of the reduction contracting compact subvarieties with finite image through very general points is at most \(s\).

## Why it works

**PROVED.** Write the current as \(\alpha+dd^c\varphi\). Make \(\beta=\alpha+C\omega\) positive and truncate by \(\max(\varphi,-j)\). Bounded-potential products integrated against \(\omega^{d-s}\) have fixed mass \(\int\beta^s\wedge\omega^{d-s}\). On the smooth open where \(\varphi>-j\) they dominate the mass of the original transverse power.

**CHECKED.** In orthonormal coordinates the ratio of \(f^*(\omega_Z^s/s!)\wedge\omega^{d-s}/(d-s)!\) to \(\omega^d/d!\) is the product of the squared nonzero complex singular values. This is the real normal Jacobian. Coarea on a disjoint partition in free target charts counts whole fibres. Positivity of that Jacobian pulls a null set of bad values back to a null set of source points.

**CITED.** El Mir extension by zero and Siu analyticity at Lelong level one give the closures. **CHECKED.** On a resolution, loops move off the proper analytic complement. A continued lift along a fibre loop is constant, so its image belongs to a finite stabilizer by properness.

## Limits

**CHECKED.** Local finiteness of the transverse form on the open part by itself supplies no global mass bound. I did not reprove the extension, bounded-potential intersection or reduction theorems.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Gauge orbit quotients alone supply neither the holomorphic submersion nor the positive closed extension.
- **ARGUED · Shafarevich holomorphic convexity problem (2026-12-26).** Test whether a candidate period map produces the extended current. This can bound reduction dimension but gives no exhaustion by itself. Untested.
