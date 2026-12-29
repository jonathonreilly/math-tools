---
name: Independent Gaussian peak functions at one boundary point
does: Select simultaneous holomorphic supports spanning the conormal space at a point satisfying almost-everywhere side conditions.
use_when: A bounded set has several normal scales, and critical points chosen independently would not give the same center.
kind: construction
field: Several complex variables
status: proved
checked: CHECKED by Codex for the incidence dimension, affine projection and square completion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symmetry-of-semialgebraic-bounded-domains-with-compact-quotient-September-24-2026/build/02_preparation.tex#L264-L388 (§3, supported point) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Symmetry-of-semialgebraic-bounded-domains-with-compact-quotient-September-24-2026/build/04_scaling.tex#L134-L198 (§5, scaling estimates)
found: 2026-12-26
---

## Statement

**PROVED (selection step).** Let \(K\subset\mathbb C^N\) be compact and \(P\) a polynomial nonzero somewhere on \(K\). Suppose all maximizers on \(K\) of
\[
 \Phi_a(q)=\log|P(q)|+|q|^2+\operatorname{Re}(a\cdot q),\quad a\in\mathbb C^N
\]
lie on a finite collection of smooth real cells \(S\subset K\) in the smooth locus of a complex \(n\)-fold \(V\). Allow a prescribed measure-zero exceptional set on each cell. Then on some cell of dimension \(d\) there is a nonexceptional \(p\) and \(2n-d\) entire functions normalized to one at \(p\), bounded by \(e^{-|q-p|^2}\) on \(K\), whose real logarithmic modulus differentials restrict to a basis of the conormal of \(S\) in \(T_pV\).

## Why it works

**CHECKED.** Critical pairs on \(S\setminus\{P=0\}\) form an affine bundle with fibre dimension \(2N-d\). Projection from this \(2N\)-manifold takes null sets to null sets locally. Actual maximizing pairs are measurable since the maximum is Lipschitz in \(a\). Their projections cover parameter space. Fubini gives a good point with a positive-measure set of maximizing parameters in its critical fibre. For each use
\[
 h_a(q)=P(q)P(p)^{-1}\exp((2\bar p+a)\cdot(q-p)).
\]
Subtracting the two values of \(\Phi_a\) leaves exactly the negative squared distance. Ambient real linear forms restrict onto the entire cotangent space. Imposing tangency zero leaves an affine surjection onto the conormal. The inverse image of a proper linear subspace is null, permitting successive independent choices.

## Limits

**PROVED.** The paper makes \(P\) vanish on the unwanted algebraic loci, and strict plurisubharmonicity rules out interior maxima. I did not recheck its stratification and generic preparation. Exceptional sets must be fixed in advance. Compactness supplies attainment and the Lipschitz bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A maximum of an action with added sources controls neither the fluctuation determinant nor the partition integral.
- **ARGUED · Boundary regularity of biholomorphisms (2026-12-26).** Try simultaneous supports when normal directions collapse at different rates. Check whether the desired stratum actually carries positive incidence measure. Untested.
