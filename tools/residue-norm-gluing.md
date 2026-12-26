---
name: Invariant norm products with prescribed restrictions
does: Upgrade generating tuples to invariant ones without losing values along lower strata.
use_when: Transition maps may form an infinite groupoid but their action in one section degree has finite stabilizer images.
kind: local-to-global
field: Complex geometry
status: proved
checked: CHECKED by Codex for nonvanishing under transport and the common exponent
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/gluing.tex#L93-L199 (generating tuples) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-after-nonvanishing-for-compact-Kahler-fourfolds-September-27-2026/build/sections/scalars.tex#L183-L254 (lattice control) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/04-boundary.tex#L1306-L1424 (higher-dimensional version)
found: 2026-12-26
---

## Statement

**PROVED step.** Work over \(\mathbb C\) with finitely many strata carrying lines and specified restriction maps compatible with multiplication. Suppose a vector space of tuples in one degree \(k\) generates at every point of every stratum and has compatible invariant lower restrictions. On the new strata assume invertible transports closed under composition and inversion, acting on sections in all multiples of \(k\), preserving multiplication and identifying line fibres on a common surjective graph resolution. Transport of any new component to another has exactly the assigned lower restrictions of the target. Suppose each orbit either has injective restriction to its lower boundary or has finite stabilizer image \(G_Z\) in degree \(k\) at one representative \(Z\). Then some common degree \(kh\) has a compatible invariant system still generating everywhere. Take \(h\) any common positive multiple of those finite image orders.

## Why it works

**PROVED.** Injectivity forces invariance on the first kind of orbit. Use powers there and on all lower entries. For the others send the representative section \(s\) to
\[
 \left(\prod_{g\in G_Z}g(s)\right)^{h/|G_Z|}
\]
and transport it. A different path permutes the factors. Every factor has the same prescribed lower value, so every product has the correct power. To generate at a point, lift it to each comparison graph. Each transported nonvanishing condition then excludes one proper linear kernel from the original tuple space. A finite union cannot cover that space. Take the linear span of the resulting products.

**PROVED source of finiteness in 034.14.** On a smooth connected nonprojective compact Kähler surface \(P\) with nowhere-zero two-form, let \(N=\mathrm{NS}(P)_\mathbb R\). A subgroup of automorphisms acts by scalars of orders \(d\) with \(\varphi(d)\le b_2(P)\) on the volume line if \(N\) is degenerate or if all elements fix the same positive-square real \((1,1)\)-class modulo \(N\). In the negative definite case project off \(N\) to get a fixed positive vector. In the degenerate case the radical is an integral isotropic direction and the middle quotient in its orthogonal flag is negative definite. All degree-two eigenvalues have modulus one, so integrality and Kronecker give the bound.

## Limits

**CHECKED.** The argument uses the image only in degree \(k\), since factors are permuted before multiplication. Averaging sections can vanish for a nontrivial scalar character. The lattice argument allows unipotent actions on cohomology and only bounds scalars. I did not verify that every geometric comparison satisfies the required fibre and lower-restriction conditions. In 034.01 construction of the inputs uses lower-dimensional induction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A centre charge of order two can be killed by multiplying copies, but a nonzero product need not have appreciable norm after integration. No spectral use seen.
- **PROVED · Kähler abundance (2026-12-26).** Apply in increasing stratum dimension after extending the lower system. This constructs sections on the entire floor. Lifting them off the floor requires another theorem.
