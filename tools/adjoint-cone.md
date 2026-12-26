---
name: Polyhedrality from a shifted interior lifting rule
does: Turns a one-sided lattice lifting implication into finite generation and saturation without assuming rational facets.
use_when: A semigroup of leading terms contains every lattice vector whose fixed translate is interior.
kind: rigidity
field: Convex and algebraic geometry
status: proved
checked: Reader verified the recurrence argument at a differentiability point and the bounded dual lattice step. The geometric adjoint lifting theorem was not rechecked.
source: §5, lifting input https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/05-adjoint-semigroup.tex#L104-L118) | §5, integral supports and saturation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-ordinary-double-point-gap-in-every-dimension-September-24-2026/build/sections/05-adjoint-semigroup.tex#L405-L557)
found: 2026-12-26
---

## Statement

PROVED · The paper treats a jet epigraph. CHECKED · Let \(\Lambda\subset\mathbb Z^{1+N}\) have full rank. Let \(K\) be a closed convex cone over \(x\in\mathbb R_{\ge0}^N\) whose part over \(x>0\) is the epigraph \(j\ge f(x)\) of a finite convex positively homogeneous function. Let \(c=(r,1,\ldots,1)\in\Lambda\cap\operatorname{int}K\). Suppose a semigroup \(\Gamma\subset K\cap\Lambda\) satisfies, for **all** \(q\in\Lambda\),
\[
q+c\in\operatorname{int}K\ \Longrightarrow\ q\in\Gamma .
\]
Then \(K\) is rational polyhedral, each primitive facet normal in the dual lattice takes value one at \(c\), and \(\Gamma=K\cap\Lambda\) is finitely generated and saturated with \(\operatorname{int}K\cap\Lambda=c+\Gamma\).

## Why it works

CHECKED · At \(y=(f(x),x)\) with \(x>0\) a differentiability point, the support \(\eta(j,z)=j-\nabla f(x)\cdot z\) annihilates \(y\). An irrational ray or primitive height above one gives \(w\in\Lambda\) with \(-\eta(c)<\eta(w)<0\), by density or the primitive value \(-1\). Approximate \(k y\) by lattice points \(l\) with error tending to zero along \(k\to\infty\) by torus recurrence. Then \(l+w\) is outside while \(l+w+c\) is strictly inside by the first-order expansion at \(x\) after dividing by \(k\). This contradicts lifting.

PROVED · An interior ball of radius \(\epsilon\) bounds every height-one support norm by \(1/\epsilon\), leaving finitely many lattice normals. Differentiability points are dense, so these recover the epigraph over the open orthant. Add the coordinate inequalities and approach its boundary along \(c\). Translating by \(c\) proves saturation, and positive integral facet values allow translation back. Triangulate and take the finitely many lattice remainders in each fundamental parallelepiped.

## Limits

CHECKED · Requiring the implication only for \(q\) already in the cone cannot exclude irrational supports. The entire exterior strip matters.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Allowed representation labels can have saturated cones while transfer amplitudes remain arbitrarily large. Check the full exterior-strip implication before using this on any proposed blocking algebra.
- Finite generation of value semigroups (2026-12-26) · ARGUED, untested. Seek one canonical shift for all degrees of a Newton–Okounkov semigroup. A single interior translate of a missing lattice element refutes it.
