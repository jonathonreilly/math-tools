---
name: Killing puncture loops by retaining exceptional curves
does: Construct a special open surface with a nonspecial general quasi-Albanese fibre whose entire fundamental group dies in the total space.
use_when: An induction tries to recover specialness of a fibre from that of the total space, or removes exceptional loci before computing multiplicities.
kind: counterexample
field: Logarithmic surface geometry
status: proved
checked: CHECKED by Codex for the disc filling, boundary intersections and degree calculation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/introduction.tex#L179-L207 (§1, counterexample) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/definitions.tex#L10-L114 (§4, two projections) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/specialness.tex#L1-L131 (§5, upper models) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Two-step-monodromy-of-special-quasi-projective-varieties-September-24-2026/build/sections/albanese-topology.tex#L15-L155 (§6, units and loops)
found: 2026-12-26
---

## Statement

**PROVED.** Choose a complex elliptic curve \(E\), distinct \(q_1,\ldots,q_n\) on \(\mathbb P^1\), \(n\ge3\), and arbitrary \(e_i\in E\). Blow up \(E\times\mathbb P^1\) at \((e_i,q_i)\). In the resulting \(Y\) remove only the strict transforms \(D_i\) of \(E\times\{q_i\}\), obtaining \(X\). Its quasi-Albanese is the projection \(a:X\to E\) with connected fibres. Its general fibre is a sphere with \(n\) punctures, of log canonical degree \(n-2\). Yet \(a_*:\pi_1(X)\to\mathbb Z^2\) is an isomorphism and the fibre group maps trivially.

The pair is special in the infimum convention. On upper smooth birational orbifold models pushing the boundary to \(\sum D_i\), no positive-dimensional neat fibration has a general-type base. Base multiplicity along a prime is the infimum over components dominating it of pullback order times boundary multiplicity, with deleted components of multiplicity infinity and unmarked ones of multiplicity one.

## Why it works

**CHECKED.** In the chart \((u,t)\mapsto(ut,t)\) the disc \(u=0\) survives and fills the puncture loop around \(q_i\). Before adding the retained affine exceptional lines the group is the product of the two fibre-factor groups. Filling all these loops kills the free factor. The section at any unmarked \(q\) preserves the elliptic group. Intersecting a principal boundary divisor with the \(i\)-th exceptional curve reads off its \(i\)-th coefficient. Hence all units are constant. Maps to abelian varieties are constant on general punctured rational fibres, and subtracting their section value in a semiabelian target leaves only units.

**PROVED.** For the other projection \(j\), \(K_Y+\sum D_i=j^*\mathcal O(n-2)\), since each exceptional correction cancels once. Plurisections from upper models extend downstairs across finitely many points, preventing a general-type surface base. A positive log-degree curve base cannot receive a nonconstant map from an unchanged elliptic fibre by Riemann–Hurwitz with the infimum weights. Thus it factors through \(j\) and connectedness forces degree one on that base. The retained multiplicity-one exceptional component over every \(q_i\) makes all its base weights zero, also upstairs.

## Limits

**CITED.** I used the manuscript's neat-model comparison for canonical dimensions without rechecking its sources. Removing the entire total transforms restores the punctured product. This example preserves virtual abelianity of the total group.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. It cautions against transporting loops from a generic gauge slice without checking which ones bound discs in the full space.
- **ARGUED · Virtual two-step conjecture for special open varieties (2026-12-26).** The induction requiring special general fibres fails already for three punctures. The conjecture about the group survives this example.
