---
name: Exact projection laws from disjoint restrictions in rank
does: Turn agreement off a null boundary into exact equality and control dyadic approximations of a two-variable cut.
use_when: The cost of a finite approximation grows without bound but disjoint tests recover rank in proportion to mass.
kind: local-to-global
field: Measured linear algebra and arithmetic cohomology
status: proved
checked: Codex checked the two error terms, order of limits and dyadic summation. Existence of the synthetic splittings and approximants is not verified.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/build/main.tex#L26340-L26563 (Synthetic III, §47, time projectors and detection estimate)
found: 2026-12-27
---

## Statement

**PROVED**, detection step in abstract form. Use an additive rank on maps with the triangle inequality and contraction under either composition. Work in its separated completion. Let \(y\) be approximable within rank \(\epsilon\) by \(x\) detected without rank loss on a finite band, with parameter \(W_\epsilon<\infty\). On a finite measure space \((S,\mu)\) suppose every open \(U\) admits finite disjoint families of test regions in \(U\) whose captured masses \(m\) approach \(\mu(U)\). Assume joint restriction on the band is split surjective with kernel projector of rank at most \(C W_\epsilon(\mu(S)-m)\). It agrees on the approximant with joint restriction of the original map, with rank measured in the same units. Joint restrictions contract rank. If all tests in \(U\) kill \(y\), then
\[
 \rho(y)\le 2\epsilon+C W_\epsilon\mu(S\setminus U).
\]
Thus agreement off a null wall gives equality even with arbitrary growth of \(W_\epsilon\). If restrictions of operators act as their zero-one indicators on each region disjoint from the walls and these tests detect all input columns, their products obey the Boolean identities.

## Why it works

**CHECKED.** For fixed \(\epsilon\), split the band image into the kernel part and a lift of its jointly tested part. The latter costs at most \(\epsilon\) because the joint map kills \(y\). Returning to \(y\) costs another \(\epsilon\). Exhaust \(U\) **before** sending \(\epsilon\) to zero. The splitting norm may blow up since ranks contract.

**PROVED** to cut \(x_i-x_j>c\), replace \(x_j\) by its lower dyadic endpoint. Adjacent cuts can disagree only on a slab of width \(O(2^{-k})\) and finitely many null walls. If the slab mass is \(O(2^{-k})\) and the difference has a band approximation with error \(e^{-k}\) and width polynomial in \(k\), the displayed bound is summable. The rank limit has the prescribed action on every compact test away from the wall. Allocate the error across all bins when constructing the band approximation.

## Limits

Separate small ranks need not give small **joint** rank. At a positive-mass wall the product of width and missed mass matters. This argument supplies neither convergence in operator norm nor trace control of an unbounded observable. **CITED** the paper uses Synthetic I and II for the sections and rank formalism, with §47's extension from finite sections and the earlier star and interpolation constructions in III.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open as an identity test.** Try disjoint restrictions on continuous gauge-invariant boundary variables. Test the joint kernel on finer partitions at a fixed band. A contact term supported on the wall or a single missed low-energy mode invisible to normalized rank kills the spectral application. Passing the identity test would still leave the size of the physical trace open.
- **ARGUED · Atiyah conjecture, untested.** A possible check on decompositions in dimension metrics, with no discreteness conclusion by itself.
