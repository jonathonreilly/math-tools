---
name: Integral marking on connected components of a graph space
does: Detect a polarized isomorphism class semialgebraically without a definable polarization.
use_when: An analytic line bundle on an open set lacks a chosen algebraic extension but candidate graphs have bounded degree.
kind: rigidity
field: Projective and semialgebraic geometry
status: proved
checked: CHECKED by Codex for the component test and the role of the integral first Chern class.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Semialgebraic-universal-covers-of-normal-projective-varieties-September-24-2026/build/sections/compact.tex#L366-L513 (§7, Chow space and integral marking)
found: 2026-12-26
---

## Statement

**PROVED (prepared version).** Let \(U\) be a semialgebraic open part of a complex projective variety \(Z\). A semialgebraic locus \(C\) in a Chow space parametrizes integral cycles of dimension \(n\) supported in \(U\), with normal projective supports. Let \(L\) be a holomorphic line bundle on \(U\) ample on each support. Fix a member \(F\), suppose \(c_1:\operatorname{Pic}(F)\to H^2(F,\mathbb Z)\) injective, and choose \(k>0\) with \(H=(L|_F)^k\) very ample. Assume
\[
 D=\int_{F'}(kc_1(L)+c_1(\mathcal O_Z(1)))^n
\]
is independent of \(F'\in C\). The subset of \(C\) isomorphic to \(F\) with its specified polarization \(L|_F\) is semialgebraic. A finite list of possible degrees suffices.

## Why it works

**PROVED.** In \(F\times Z\) with the product embedding using \(H\), use the degree \(D\) Chow space. Impose that each integral graph projects bijectively to \(F\) and injectively onto a member of \(C\). These are semialgebraic incidence tests. Both projections are finite birational, hence isomorphisms by normality. Every polarized graph has the required degree by expanding the embedding class.

**CHECKED.** Projection of universal incidence to \(F\) times the graph parameter space is a closed bijection by compactness of \(Z\). Its inverse gives continuous evaluation. A path of graphs therefore preserves \(c_1(g^*L)\) integrally on \(F\). The marking selects whole connected components, of which there are finitely many, and projecting gives the required locus. In a connected proper analytic cycle family, integrating smooth Chern representatives gives a continuous integer and hence the fixed degree.

## Limits

**CITED.** For simply connected normal projective \(F\) the paper uses compactness of \(\operatorname{Pic}^0\) and the exponential sequence for injectivity. I did not verify the construction of the entire Chow parameter space. On an elliptic curve degree-one line bundles can vary with constant Chern class, defeating the component test for a given graph.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A discrete Chern label does not determine Wilson action.
- **ARGUED · Compactifiable universal covers (2026-12-26).** Test uniform graph degree before trying to control variation of compact factors. Infinite degree sets require a further finiteness argument. Untested.
