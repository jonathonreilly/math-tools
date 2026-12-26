---
name: Odd-index transfer and two spare coordinates
does: Promote homological stability of inverse systems to levelwise surjections and trivialize a conjugation action.
use_when: The congruence tower has indices invertible in the coefficient field and elementary generators have small support.
kind: algebraic
field: Group homology and high-dimensional expansion
status: proved
checked: Author of this entry checked the cokernel argument, stable range arithmetic and complementary block action by hand.
source: §4 stabilization https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-degree-coboundary-expanders-in-every-dimension-September-24-2026/build/source/sections/homology.tex#L83-L200 | §4 conjugation and vanishing https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-degree-coboundary-expanders-in-every-dimension-September-24-2026/build/source/sections/homology.tex#L202-L263 | §5 skeleton weights https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-degree-coboundary-expanders-in-every-dimension-September-24-2026/build/source/sections/expansion.tex#L94-L156
found: 2026-12-22
---

## Statement

**PROVED.** Let \(k=\mathbb F_q\) for an odd prime \(q\), \(R=k[t]\), \(\Gamma_a(m)=\ker({\rm SL}_a(R)\to{\rm SL}_a(R/t^m))\), \(m\ge1\), with trivial \(\mathbb F_2\) coefficients. For integers \(h\ge0,\ a\ge2h+1\), stabilization by one identity coordinate is onto in homology through degree \(h\) at every level. For \(N=2d+1,\ d\ge3\), conjugation by \({\rm SL}_N(R)\) therefore acts trivially through degree \(d-1\). With \(U\) the preimage of the upper unitriangular group at \(t=0\), one has \(H_j(\Gamma_N(m))\cong H_j(U)\) in these degrees.

## Why it works

**CITED.** Morrow's Tor-unitality theorem for ideal powers and Iwasa's integral pro-stability give the system comparison. **PROVED.** Relative stable range at most two follows by changing \(b_2\) by \(v b_\ell\), \(v\in t^mR\), for a unimodular row congruent to \(e_1\), \(\ell\ge3\). Avoid the bad residue at each prime of \(b_1\) where \(b_\ell\ne0\) modulo that prime. Other prime divisors already have another nonzero coordinate. A right inverse \(c\) is corrected to \(e_1+(1-b_1)c\) to lift the relation to the integer unitization. Universal coefficients use both degrees \(j,j-1\) and give pro-zero cokernels mod two.

**CHECKED.** For each \(m\), some later cokernel maps to it by zero. But every deeper subgroup has odd index by filtering successive congruence layers inside additive matrix groups. Inclusion after transfer is multiplication by that index, hence the identity. Transition maps on target homology, thus on cokernels, are onto. The zero map onto a group forces the group to vanish.

Two stabilizations start at \(N-2=2(d-1)+1\). Permutations move this surjecting block off either pair of coordinates. Every elementary transvection centralizes such a block and therefore fixes every class. Elementary generation gives the assertion. Taking coinvariants by the odd quotient \(U/\Gamma_N(m)\) is exact and now does nothing to homology.

## Limits

**PROVED.** The paper separately proves vanishing for \(U\) using an opposition complex and obtains coboundary expansion from a **CITED** cosystolic inequality, with loss at most \(q^{\binom N2}\) on passing to the \(d\)-skeleton. **ARGUED.** No external stability, building or expansion theorem was reverified here. A pro-zero kernel need not vanish by the same argument. Surjectivity of transitions on the kernel would require its own proof.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct use seen. A doubled four-torus cover has even degree, and transfer followed by projection is zero mod two. Even an odd refinement would leave the torus cohomology. This blocks a direct application to center flux.
