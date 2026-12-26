---
name: Recovering an omitted place by a scalar-invariant parameter
does: Satisfy finitely many local openings and avoid a codimension-two locus at all remaining reductions while controlling a projective limit.
use_when: A rational construction survives common rescaling, but approximation must leave one completion free.
kind: construction
field: Arithmetic groups
status: proved
checked: CHECKED by reader for finiteness of exceptional fibers and recovery of the omitted limit. Strong approximation is cited. Single-pole tests specific to the group were not audited.
source: §2 avoidance https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/build/sections/foundations.tex#L264-L346 | Function fields §3 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/03-approximation.tex#L20-L120 | §3 torus norm https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/margulis-platonov-global-function-fields.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-global-function-fields-October-5-2026/build/paper/03-approximation.tex#L122-L167
found: 2026-12-26
---

## Statement

PROVED · Let \(k\) be a number field or global function field, \(v_0\) nonarchimedean, \(E\) an affine vector space over \(k\), \(Z\) closed of geometric codimension at least two. Take \(0\ne d\in E(k)\) whose point at infinity misses the projective closure of \(Z\). Fix a splitting of \(E\to E/kd\). Include in finite \(\Sigma\) the omitted place, all archimedean places and model exceptions so the splitting is integral, \(d\) primitive and projection of \(Z\) finite with geometric fiber sizes at most \(D\) outside \(\Sigma\). Also include all residue fields of size at most \(D\).

For any nonempty open sets in \(E(k_v)\) at \(v\in\Sigma\setminus\{v_0\}\) there is a single \(y\in E(k)\) and \(l\in k\) with arbitrarily large \(|l|_{v_0}\) such that \(y+ld\) meets every opening and is integral with reduction outside \(Z\) elsewhere off \(\Sigma\). In particular any degree-zero rational parameter map \(\Phi\) regular near \(d\) at \(v_0\) satisfies \(\Phi(y+ld)\to\Phi(d)\) there.

## Why it works

PROVED · Projection from the missing point at infinity is proper over the affine quotient and cannot contain a whole fiber line. Its image on \(Z\) is closed and proper by dimension. CITED · Additive strong approximation off \(v_0\) supplies a quotient point outside this image, integral off \(\Sigma\) and in the projected openings. If necessary use an auxiliary integral opening. Lift it to \(y\). A polynomial separating the quotient point from the image has nonzero rational value. Only finitely many more primes can therefore obstruct the line. Avoid at most \(D\) residues at each, impose the finitely many conditions on \(l\) and apply the same approximation again.

CHECKED · Shrink to relatively compact openings. Infinitely many choices away from \(v_0\) cannot stay bounded there by adelic discreteness. Rescale to \(d+y/l\). In the paper a norm of a cocharacter into an anisotropic torus has scalar cocharacter equal to the Galois sum, hence zero. Products of conjugated powers keep the resulting rational point in the intended abstract coset.

## Limits

CHECKED · A codimension-one locus can project onto the whole quotient. Controlling reductions of parameters need not control poles of \(\Phi\). Single-pole behavior requires its own checks.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no application seen. Arithmetic avoidance of a proper locus gives no usable probability bound for a neighborhood of that locus.
