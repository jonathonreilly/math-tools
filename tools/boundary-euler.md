---
name: Vanishing of nearby Euler values at dlt crossings
does: Eliminate the crossing strata from a nearby Euler integral even at singular points of a threefold.
use_when: A reduced central fibre meets horizontal deletions, and normal crossings hold only generically along the strata.
kind: local-to-global
field: Log geometry and nearby cycles
status: proved
checked: CHECKED by Codex for the two-branch dimension argument and both inclusion–exclusion cases.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/08-nearby.tex#L1-L238 (§6, boundary covers, vanishing and Euler comparison) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Topological-triviality-of-mu-constant-families-of-surface-singularities-September-24-2026/build/sections/09-surface-estimates.tex#L13-L50 (§6, interior smoothing correction)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(Z\) be a normal complex algebraic threefold, \(B=\sum B_i\) reduced with distinct \(\mathbb Q\)-Cartier prime components, and \((Z,B)\) divisorial log terminal (dlt). Let \(f\) be regular with reduced zero divisor \(V\) a nonempty sum of some of these components. Write \(H=B-V\). Then the unshifted nearby Euler function satisfies
\[
  \psi_f(\mathbf1_{Z\setminus H})(z)=0
\]
at every \(z\in V\) on at least two components of \(B\). Here \(\psi_f\) evaluates the local Milnor fibre Euler characteristic on closed indicators and extends additively.

For a projective flat family over a smooth pointed curve, use a local base coordinate for \(f\), \(V\) the central fibre, \(H\) horizontal. Suppose the nearby complements are smooth. For each component \(S\) of \(V\), delete all other boundary components to get \(S^\circ\). Then, for small \(t\ne0\),
\[
 \chi_c(Z_t\setminus H)=
 \sum_S\chi_c(S^\circ)+
 \sum_S\sum_{x\in S^\circ\cap{\rm Sing}(S)}(\chi(M_x)-1),
\]
with \(M_x\) the local smoothing fibre. Each correction is nonnegative.

## Why it works

**PROVED.** Locally write \({\rm div}(g_i)=m_iB_i\). Normalize in a field adjoining all \(m_i\)-th roots of the \(g_i\). The cover is étale in codimension one and wherever all branches are Cartier. Total pullbacks are reduced Cartier. Log discrepancies scale by ramification index. Each upstairs centre meets the simple normal crossing locus by applying the dlt criterion downstairs and étaleness there.

**CHECKED.** At least three upper branches through a point give a zero-dimensional centre, hence simple normal crossings there. With exactly two they lie over distinct lower branches, so each is locally the entire corresponding Cartier pullback. On the first normal surface the second cuts a generically reduced Cartier curve without embedded points. Its components are smooth by the dlt stratum theorem. Two meeting would force a zero-dimensional centre, impossible at a simple normal crossing of just two branches in dimension three. Thus the local ring modulo the two equations is regular of dimension one. Lifting generators bounds the ambient embedding dimension by three and forces transversality.

**CHECKED.** Upstairs the equation is \(z_1\cdots z_r\) with \(h\) additional horizontal coordinate planes, \(r+h\ge2\). For \(r\ge2\), on every horizontal intersection the Milnor fibre retracts onto \((S^1)^{r-1}\). For \(r=1\) each value is one, and inclusion–exclusion gives \((1-1)^h=0\). Off \(V\), finite pushforward of the open indicator is the degree times the lower indicator. Proper compatibility of nearby Euler functions therefore descends zero without any condition on covering monodromy.

## Limits

**CITED.** Integration uses proper compatibility. The sign uses Greuel–Steenbrink for \(b_1=0\) and the Stein dimension bound for \(b_{>2}=0\), giving \(\chi=b_0+b_2\ge1\). I did not verify these results or the dlt centre theorem. Euler vanishing allows nontrivial nearby cohomology, already for \(xy=t\). Higher dimensions lose the smooth intersection-curve argument.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A torus factor of zero Euler characteristic still has positive Haar mass, so this cancellation does not remove a Wilson zero mode.
- **PROVED · Surface equisingularity (2026-12-26).** The sign is the needed input to [euler-square](euler-square.md).
