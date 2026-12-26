---
name: Uniform weight cutoff for a logarithmic deformation
does: Pass vanishing of a filtered cohomology colimit at one parameter to all non-torsion parameters.
use_when: Every finite jet dies eventually but no transition is known to kill the whole formal family.
kind: local-to-global
field: Geometric Langlands and mixed Hodge theory
status: proved
checked: Codex checked stabilized images, the generator cutoff and the counterexample without a uniform bound.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-quantum-geometric-Langlands-at-irrational-level-October-4-2026/quantum-langlands.pdf) §5, non-torsion rank and logarithm colimit tests, §6, uniform weight estimate [TeX lines 265–453](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-quantum-geometric-Langlands-at-irrational-level-October-4-2026/build/sections/05-deformation.tex#L265-L453)
found: 2026-12-22
---

## Statement

PROVED (algebraic core at one stalk). Let $K_i$ be a filtered diagram of perfect complexes over $A=\mathbb Q[q,q^{-1}]$. Use derived fibers. Assume

- In every degree, every transition on the cohomology of derived fibers has the same rank as the generic map at every complex $q\ne0$ of infinite multiplicative order.
- For $C_{i,n}=K_i\otimes_A^L\mathbb Q[h]/h^n,\ q=\exp h$, cohomology carries functorial mixed Hodge structures. The sequences for truncation from $n$ to $a\le n$ give mixed long exact sequences from $C_{i,n-a}(a)\to C_{i,n}\to C_{i,a}$, with first arrow multiplication by $h^a$ and weight shift $-2a$. Use $C_{i,0}=0$.
- For every $d$, $\mathrm{colim}_i H^d(C_{i,1})=0$ and these spaces have weights $\le C_d$ independent of $i$.

Then the cohomology colimit vanishes at every such non-torsion $q$, degree by degree. In fact each fixed stage and degree has a single later transition zero at all those parameters.

## Why it works

CHECKED. Exactness gives vanishing at each finite length and the same upper weight bound. Set $P_i=K_i\otimes_A^L\mathbb C[[h]],\ M_i=H^d P_i$. The universal coefficient sequence has left term $M_i/h^n M_i$, middle $H^d(C_{i,n})_\mathbb C$ and right term $H^{d+1}(P_i)[h^n]$. The last transition from length $m$ to $n$ multiplies by $h^{m-n}$, so for $m-n$ at least the torsion exponent the stabilized image is exactly the left term. This avoids treating all special-fiber classes as liftable.

Use the functorial complex splitting of mixed Hodge structures (CITED) to lift a homogeneous basis modulo $h$ coherently through these images. Completeness and Nakayama give finitely many generators. For one of weight $w$ choose $a$ with $C_d-2a<w$. A transition killing its length-$a$ image kills every longer image, since the kernel has weights $\le C_d-2a$. Take a common later stage for the generators. Inverting $h$ tests generic rank because $q=\exp h$ embeds $\mathbb C(q)$ in $\mathbb C((h))$. Now apply the finite-map rank hypothesis.

PROVED source route to that hypothesis. Record Kummer arguments by graphs in one multiplicative coordinate, multiplying coordinates for products. For the finite geometric diagrams of §5, quasi-unipotence at zero and infinity makes a non-torsion twist clean. Artin vanishing concentrates the integral of perverse terms in degree zero, so Euler characteristics compute ranks on images. The mixed origin and compatibility of the actual diagrams are essential.

## Limits

CHECKED. Take copies of $A$ in degree zero with transitions $q-1$. Every fixed jet eventually dies, yet every non-torsion fiber map is invertible. There can be no compatible **uniform** upper weight bound as above. Object dimensions alone cannot replace transition ranks. I did not check the stack reductions, the weight bound for all Whittaker stages or the global equivalence.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct transfer. Finite-order perturbative cancellation admits the same failure. Test repeated multiplication by a vanishing parameter before inferring a uniform remainder.
- Deformation of geometric Langlands equivalences at special levels — ARGUED, untested outside the source. Root-of-unity fibers require separate control.
