---
name: Transport across a collapsed fibre by finite rectangles
does: Extend local product coordinates across a singular set and propagate them with a diameter bound instead of path lengths.
use_when: The metric identifies whole fibres and a path in a fibre may have no controlled length.
kind: local-to-global
field: Complex geometry and foliations
status: proved
checked: Codex checked the finite-degree reduction, the reset of the starting germ and both diameter inductions.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Universal-cover-splitting-for-compact-Kahler-manifolds-September-23-2026/paper.pdf Appendices B–D and §6
found: 2026-12-26
---

## Statement

**PROVED.** Let $M$ be smooth complex projective with two complementary integrable holomorphic tangent subbundles $E_1,E_2$. If $P\subset M$ is a nonempty connected simply connected projective algebraic set, any two points joined in it by chains of rational curves, there is a connected open $U\supset P$ and holomorphic $c:U^2\to M$ agreeing near the diagonal with the operation taking component one from the first point and component two from the second in product coordinates. In particular $c(x,x)=x$, $d_ic$ takes values in $E_i$ and kills $E_{3-i}$.

**PROVED** (grid step). Suppose on a manifold with those foliations there is a continuous pseudometric $d$ and $\delta>0$ such that every set of diameter $\le2\delta$ lies in such a crossing domain, with $c$ separately 1-Lipschitz on the set. Then every continuous path is the diagonal of a continuous rectangle locally separated in product coordinates. Two continuous intrinsic leaf paths in the respective foliations starting together can instead be prescribed as its axes.

## Why it works

**PROVED.** On a tree of rational curves first fill component squares from the diagonal. On pairs of distinct components use the inward axes in increasing tree distance. Uniqueness gives agreement on subtrees. Transport the transverse holonomy germs as well as the values. For $Q=P^2$, three-marked genus-zero stable maps with fixed first value in $Q$ provide rational routes to all second values. **CITED.** Properness gives closed algebraic evaluation images at each degree. **CHECKED.** On each irreducible component some degree covers the component by Baire, since proper algebraic subsets have empty interior. Finitely many degrees suffice.

**PROVED.** Semialgebraic choice gives interval-by-interval lifts of paths. They can jump at endpoints. At each restart transport the *current* germ backwards along the new starting tree, then forwards from this fixed recovered germ on all trees of the interval. At a node, $xy=a$ permits close routes as the tree smooths. Stability of continuation and simple connectedness give coherent ambient germs. Shrink finitely many charts and discard closed disagreement sets away from $Q$ to get a neighborhood.

**CHECKED.** Subdivide paths into pieces of diameter $\le\delta$. Two incident edges have union diameter $\le2\delta$. Apply $c$ to their pair of values. The derivative identities recover the edges and separate nonexpansion bounds every new parallel slice by $\delta$. For axes fill by increasing index sum. For a diagonal path first fill diagonal squares using that path twice, then fill by increasing index difference in absolute value. No rectifiability is needed.

## Limits

The neighborhood theorem alone gives no Lipschitz constant. In Appendix D, real analytic product metric identities on the regular locus, approximation by paths avoiding analytic sets and compactness of the metric quotient supply it. A factor above one can grow with grid depth. I did not check the stable-map compactification or metric completion inputs.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED.** No direct use. A gauge quotient collapses fibres, but mixing two halves of a connection need not descend through independent boundary gauge changes. Test that operation on gauge-equivalent representatives before claiming nonexpansion.
