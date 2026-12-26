---
name: Ramification cancellation via logarithmic weights
does: Control the denominator of a vertical order without bounding the degree of semistable reduction.
use_when: The model changes after a large base cover but the pulled-back form descends.
kind: bound
field: Logarithmic geometry
status: proved
checked: CHECKED by Codex for the ramification law, sign on a transverse cut and character cancellation
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-log-Iitaka-fibrations-and-bounded-moduli-denominators-October-4-2026/build/sections/weights.tex#L25-L122 (definition and finite maps) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-log-Iitaka-fibrations-and-bounded-moduli-denominators-October-4-2026/build/sections/weights.tex#L246-L358 (horizontal residue) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-log-Iitaka-fibrations-and-bounded-moduli-denominators-October-4-2026/build/sections/degeneration.tex#L101-L219 (product normalization) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-log-Iitaka-fibrations-and-bounded-moduli-denominators-October-4-2026/build/sections/degeneration.tex#L331-L489 (character bound) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-log-Iitaka-fibrations-and-bounded-moduli-denominators-October-4-2026/build/sections/fibration.tex#L232-L301 (slice computation) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Pluricanonical-Iitaka-Fibrations-October-3-2026/build/sections/denominators.tex#L75-L284 (canonical precursor)
found: 2026-12-26
---

## Statement

**PROVED using companion theorems.** Fix \(s\ge0,m\ge1\). Over \(K=\mathbb C(C)\) for a smooth projective curve, let \(V\) be a normal geometrically integral projective \(s\)-fold with effective rational \(B\), geometrically lc. A nonzero rational relative \(m\)-canonical form \(\phi\) must satisfy \(\operatorname{div}_V\phi=-mB\). At a point with rational uniformizer \(z\), use the absolute form \(\Omega=\phi\wedge(dz/z)^{\otimes m}\) via the determinant identification. Then
\[
 w=\inf_{E\mid c}\frac{\operatorname{ord}_E\Omega+m}{m\operatorname{ord}_E z}
 \quad\text{satisfies}\quad q(s,m)w\in\mathbb Z .
\]
Take normalized divisorial valuations restricting to positive multiples of \(\operatorname{ord}_c\). No separate multiplicity bound is assumed.

## Why it works

**PROVED.** A dlt preparation gives \(\operatorname{div}\Omega/m+T+H=w f^*c\) near the fibre, \(T\) the reduced fibre and \(H\) horizontal. For a coefficient-one branch of \(H\), residue lowers dimension without changing \(m\). On its Stein curve of bounded degree \(D_s\) (CITED 034.12), the new weight is \(ew\) with ramification \(e\le D_s\). Discrepancies give the lower bound, a crossing with \(T\) gives equality. Multiply the induction denominator by \(\mathrm{lcm}(1,\ldots,D_s)\).

In the remaining klt case pass to the paper's comparison cover and semistable factors. Normalize factor forms \(\eta_i\) of degree \(p_i\mid m\) to weight zero by powers of a base parameter \(u\). The product has weight zero since the absolute product uses just one logarithmic base differential and a product of zero-order strata attains zero. Thus \(\phi=a\bigwedge_i\eta_i^{m/p_i}\) there, \(a\) a base scalar. For inertia order \(l\) and a factor-preserving power \(b=s!\), descent forces
\[
 l w=\operatorname{ord}(a)/m,\qquad
 \zeta_l^{b\operatorname{ord}(a)}\prod_i\lambda_i^{m/p_i}=1 .
\]
Here \(\lambda_i\) are leading factor scalars. Abelian factors use the integral Hodge lattice. On other factors coherent Lefschetz gives a bounded power fixing a point or the character already has order at most two. Stabilize a component, take residue, and apply the normal index theorem (CITED 034.10) to its cyclic quotient. A common exponent \(Q\) gives \(l\mid bQ\operatorname{ord}(a)\), so \(mbQ\) clears \(w\).

## Limits

**CHECKED.** Ramification \(r\) multiplies \(\operatorname{ord}\Omega+m\) by \(r\), and the new base parameter has order \(r\operatorname{ord}z/l\). On a transverse cut with exact base coefficient \(\alpha\), crepant coefficients \(b_E\) and multiplicities \(a_E\), division by the log parameter gives \(w=\alpha-1+\inf(1-b_E)/a_E\). This controls the moduli coefficient modulo integers. The discriminant requires its own bound. I did not verify the semilinear splitting, equivariant good models or the normal index theorem independently.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A deck phase cancels a valuation modulo integers, while the real logarithmic remainder can vary continuously.
- **PROVED · Effective log Iitaka problem (2026-12-26).** Transverse cuts give a common Cartier multiple on a smooth model determining the moduli part. This does not produce a base point free multiple of an arbitrary nef moduli divisor.
