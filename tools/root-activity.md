---
name: Filling root intervals by two-edge return cycles
does: Turn local cut activity and approximate composition into full activity of each directed root.
use_when: An implication is reliable on average over shifts and one can return to a label by adding two independent increments.
kind: rigidity
field: Higher-rank dynamics
status: proved
checked: CHECKED by Codex by integrating path defects, checking the uniform characteristic function gap and iterating the first failed transition. No check of the packet entropy input.
source: Root arrays and interval positivity https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Sextic-Torus-Packets-October-5-2026/build/sections/combination.tex#L126-L263 | Uniform convolution and cycles https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equidistribution-of-Primitive-Sextic-Torus-Packets-October-5-2026/build/sections/combination.tex#L264-L462
found: 2026-12-26
---

## Statement

PROVED for six indices. CHECKED finite-index version. For fixed \(n\ge3\) let \(G_{ab,i}:\mathbb R\to\{0,1\}\) be measurable for directed pairs \(a\ne b\), converging locally weak-star in \(L^\infty\) to \(F_{ab}\). Assume for every bounded rectangle and every distinct \(a,b,c\)
\[
 \iint G_{ab,i}(s)G_{bc,i}(t)(1-G_{ac,i}(s+t))\,ds\,dt\to0.
\]
For every rational vector \(v\) of sum zero, rational \(r>0\), and nonempty proper cut \(J\), require some \(a\in J,b\notin J\) with
\(\int_{v_b-v_a-r}^{v_b-v_a+r}F_{ab}>0\).
Then each \(G_{ab,i}\to1\) in local \(L^1\).

## Why it works

At fixed \(v,r\) the edges with positive integral form a strongly connected directed graph. To reach an interval, choose the desired difference inside it and \(r\) small enough for a path of at most \(n-1\) edges. Compose a simple path. The sum of its parameters has bounded density under interval Lebesgue measures, so the composition errors still vanish after integration. Every target interval therefore has positive limiting activity.

For \(a\to b\), choose a third index \(c\). For each of \(c\to a,a\to c\), mix uniform laws on the active parts of \((-2,-1),(1,2)\) to give mean zero. Their densities stay bounded, variances are at least one. The sum has density \(p_i\) supported on \([-4,4]\). Composing first into \(c\to b\) and then back gives
\(\int_I\int G(t)(1-G(t+u))p_i(u)\,du\,dt=o(1)\)
on every fixed bounded interval \(I\). By counting the first failed transition on an enlarged interval the same holds for any fixed convolution power.

For mean-zero densities bounded by \(M\) on \([-B,B]\) with variance \(\sigma^2\ge v_*>0\), some fixed power is uniformly bounded below on \(I-I\). Indeed near zero \(\phi(t)=1-\sigma^2t^2/2+O(B^3|t|^3)\) and \(|\phi(t)|\le e^{-v_*t^2/4}\). For \(|t|\ge\delta\), preimages of any phase arc of radius \(a\) have length at most \(a(2B/\pi+4/\delta)\). Choose \(a\) so they carry at most half the mass. Then \(|\phi|\le(1+\cos a)/2=\rho<1\). The rescaled inversion tail is at most \(2\pi M\sqrt m\,\rho^{m-2}\) by Plancherel. Dominated convergence on the central range gives the uniform Gaussian approximation to \(\sqrt m\,p^{*m}\) on fixed compact sets. Thus \(c(\int_I G)(\int_I(1-G))=o(1)\) with fixed \(c>0\). The first factor stays positive.

## Limits

Activity at a single parameter or an average over only one cut is insufficient. The uniform lower bound uses fixed support and density bounds. The cycle needs the third vertex. The arithmetic paper obtains the cut hypothesis through entropy on long segments and a product rule for approximate conditionals.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, failed for a literal root substitution). SU(2) has just two matrix indices. A block construction would need a third independently composable label and both return orientations at positive density uniformly in the cutoff. Even full support alone supplies no numerical gap.
- Higher-rank diagonal rigidity (2026-12-26, ARGUED, open). Look for segment entropy on every cut for packets in other composite degrees. A neglected orientation invalidates the first step.
