---
name: Tracking a component of full jet kernels
does: Convert a plateau in moving base loci to ordinary ideal powers and intersection bounds.
use_when: Sections vanish unusually deeply at a moving point and the lowest jet system has a positive-dimensional base component there.
kind: local-to-global
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the order loss, ordinary-power argument and multiplicity factor
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-characteristic-zero-September-24-2026/build/sections/common-tools.tex#L189-L277 (base component lemma) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-characteristic-zero-September-24-2026/build/sections/common-tools.tex#L290-L444 (moving multiplicity) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fourfold-nonvanishing-by-minimal-metrics-and-moving-jets-September-27-2026/build/sections/moving-centers.tex#L129-L259 (fourfold use)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(Z\) be integral complex projective of dimension \(d\), \(P\) nef big semiample rational Cartier, and \(k>0\) integral with \(kP\) Cartier. Take \(d+1\) positive levels \(\tau_i=\tau_0+i\delta\), \(k\delta\ge4\). For very general smooth \(x\), assume all full spaces
\[
 \mathcal H_i(x)=\{s\in H^0(Z,kP):\operatorname{ord}_x s\ge\lceil k\tau_i\rceil\}
\]
are nonzero and the lowest base locus has a positive-dimensional component through \(x\). After parameter extension and shrinking, one adjacent pair has a common moving integral component \(V\) of dimension \(1\le f<d\) sweeping \(Z\). At its generic point the entire higher base ideal lies in \(I_V^h,\ h=\lceil k\delta/2\rceil\). The same holds generically on the total incidence. If \(Z\) is also \(\mathbb Q\)-factorial klt, take a resolution \(g:V^*\to V\), set \(H=g^*(P|_V)\) and write \(a=d-f\). For a general member there is a rational \(0<c\le ak/h\le2a/\delta\) with
\[
 H^f\le (k/h)^a P^d,\qquad
 (K_{V^*}-g^*(K_Z|_V))\cdot H^{f-1}\le c H^f .
\]

## Why it works

**PROVED.** Follow nested components containing the mark. Dimensions cannot increase at every step. Spread an equal pair and take a frame of the higher kernel bundle on the constant-rank open. Differentiate coefficients in the parameter while keeping the evaluation point fixed. Each derivative costs at most one order at the moving mark. Every derivative of length below \(h\) thus belongs to the entire lower system and vanishes on the incidence. Since the incidence dominates \(Z\), its equations generically read \(t'=F(t'',z)\) in parameter and evaluation coordinates. Holding \(t'',z\) fixed makes \(t'\)-derivatives exactly normal derivatives to every order. Taylor expansion and faithful flatness give ordinary powers, also on general fibres.

For \(a=d-f\), cut by \(a\) general sections, dropping unrelated fixed components before each cut. They cannot contain \(V\) before the last cut by maximality. In the regular generic local ring the resulting parameter ideal has multiplicity at least \(h^a\). Nefness gives \(h^a P^f V\le k^a P^d\). Blowup bounds the generic threshold by \(a/h\). Average enough general members at that threshold and apply the paper's numerical subadjunction.

## Limits

**CHECKED.** In fact all derivative orders below \(1+\lceil k\tau_{i+1}\rceil-\lceil k\tau_i\rceil\) qualify. Arbitrary chosen subsystems need not contain those derivatives. Exceptional components can have zero \(P\)-degree. I did not independently prove numerical subadjunction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** An order plateau would have to occur in a number of levels bounded in physical units. Using the dimension of the lattice configuration space makes that number diverge. No direct use.
- **PROVED · Nonvanishing and index problems (2026-12-26).** In 034.06 the component would yield a bounded curve or a correspondence. In 034.10 one repeats the construction on smaller Iitaka fibres.
