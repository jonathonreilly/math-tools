---
name: Detecting a negative curve on a fixed surface
does: Promotes generation outside moving codimension-three sets and zero limiting square to nefness.
use_when: The offending curve could lie in the singular or base locus and a general surface misses it.
kind: local-to-global
field: Projective birational geometry
status: proved
checked: Reader checked the principal-parts argument at singular curve points and the sign and uniformity of the Hodge index estimate. The preceding construction of the model was not checked.
source: §3, approximation hypotheses https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-in-numerical-dimension-one-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-in-numerical-dimension-one-September-24-2026/build/sections/numerics.tex#L1-L31) | §3, ambient jets and fixed surface https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-in-numerical-dimension-one-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-in-numerical-dimension-one-September-24-2026/build/sections/numerics.tex#L161-L455)
found: 2026-12-26
---

## Statement

PROVED · Let \(Y\) be a normal projective complex \(n\)-fold, \(n\ge3\), smooth in codimension two. Let \(L,B\) be rational Cartier classes, \(M_j=L+t_jB\) with positive rational \(t_j\to0\). For each \(j\) assume some positive Cartier multiple \(d_j M_j\) is globally generated outside a closed set of codimension at least three. If \(L^2 H^{n-2}=0\) for one very ample \(H\), then \(L\) is nef.

## Why it works

PROVED · Given a negative curve, choose a point \(x\) on it avoiding the images of nondominating components over that curve on a fixed resolution. Cut by \(n-2\) very general hyperplanes through \(x\). Each surface component meets each bad set and the singular locus in finitely many points. Its \(M_j\)-square is nonnegative by moving two sections. Their weighted sum tends to zero. Fix one component through \(x\) and a point \(z\) on its strict transform above \(x\). Through \(z\) cut out a curve dominating the negative curve.

CHECKED · On this curve's normalization embed the ambient cotangent bundle into copies of a line of degree \(g>0\). For any nonzero pullback section of \(kM_j\), the minimum ambient order \(b\) along the curve gives a nonzero order-\(b\) symbol on the normalization. Lower jets vanish on the reduced curve and the principal-parts sequence splits locally. Thus \(bg+k\deg M_j\ge0\) there, giving order at least \(ck\) at \(z\) with \(c>0\) fixed for large \(j\).

PROVED · Resolve the chosen surface and blow up one point over \(z\). The fixed divisor \(F\) of the induced system contains the last exceptional curve \(e\) with coefficient at least \(ck\), and all its components are contracted by the map \(f\) to the surface. CITED · Hodge index gives \((J F)^2\le K(-F^2)\) for fixed ample \(J\), since \(F\perp f^*H\). CHECKED · The moving square is \(k^2 M_j^2+F^2\ge0\), so \(M_j^2\ge c^2(Je)^2/K\), impossible.

## Limits

ARGUED · Fix the resolution and \(e\) before changing \(j\). A moving intersection form need not give the same coercivity constant. No bound on the multiples \(d_j\) is needed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A fixed finite set of probes can miss escaping modes. The analogue would need a uniform lower overlap on one fixed test space, which the lattice pressure does not supply.
