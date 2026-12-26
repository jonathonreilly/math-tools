---
name: Pinning a type assignment by color refinement
does: Use only unary and pair weights to suppress every competing part-preserving map, including collisions.
use_when: One particular labeling has the required sign but a partition sum averages over all maps.
kind: construction
field: Extremal combinatorics
status: proved
checked: Author of this entry checked the score gap by completing squares and ran incidence refinement on all 35 vertices.
source: §3.4 pinning https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/kernel.tex#L375-L511 | §2 discreteness https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/complex.tex#L142-L192
found: 2026-12-22
---

## Statement

**PROVED.** Let \(F=(P\sqcup Q,E)\) be finite bipartite, initially colored by part. In round \(t\) replace the color of \(u\) by the pair of its old color and the histogram \(h_t(u)\) of old neighbor colors. Suppose after \(R\ge1\) rounds all colors are distinct. There exist integer scores \(s_a,s_{ab}\) on vertices and all \(P\times Q\) such that
\[
 S(f)=\sum_u s_{f(u)}+\sum_{uv\in E,\ u\in P}s_{f(u)f(v)}
\]
has \(S(1)-S(f)\ge1\) for every part-preserving map \(f\ne1\). No injectivity or edge condition on \(f\) is needed. Here \(1\) denotes the identity.

## Why it works

**PROVED.** For old colors \(\ell\), use vertex scores \(-\|h_t(a)\|^2\) and pair scores \(2h_t(a)_{\ell(b)}+2h_t(b)_{\ell(a)}\). The resulting total \(F_t\), while old colors are preserved, satisfies
\[
 F_t(1)-F_t(f)=\sum_u\|h_t(u)-h_t(f(u))\|^2.
\]
Each source incidence appears once in the cross term for its endpoint, even when target types repeat. Weight round \(t\) by \(L^{R-t}\), where \(L=2+\max_{f,t}|F_t(1)-F_t(f)|\). At the first failed round the integer loss exceeds all possible later gains by the geometric sum bound.

**CHECKED.** In \(\sum_f c_f e^{\rho S(f)}\), competitors after factoring out the identity weight cost at most \(e^{-\rho}\sum_{f\ne1}|c_f|\) for \(\rho>0\). Use priors proportional to \(e^{\rho s_a}\) separately on each part, and activate a whole interaction with probability \(e^{\rho(s_{ab}-\max s_{cd})}\). This gives a common normalization when every surviving correction pays once per edge. Direct refinement gave 2, 4, 10, 20, 35 classes.

## Limits

**CHECKED.** A nonidentity part-preserving automorphism ties every such score by permutation of both sums. Discreteness is a sufficient test. The construction gives no useful uniform bound on the required score range for growing graphs. I checked the finite score mechanism separately from the rank-layer asymptotics.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — Failed for an unmarked periodic lattice. Translations already prevent a unique identity. An anchored defect graph could pass the color test, but changing its priors changes the Wilson law.
- ARGUED · Graph isomorphism — limited to instances distinguished by color refinement. Test for stable nonsingleton cells first.
