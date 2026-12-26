---
name: Uniform quadratic returns and extension of dense runs
does: Force one translation to return every color, then promote a forbidden-return rule to exact invariance.
use_when: Only finite patterns persist under limits, and a change of color forbids a simultaneous return depending on the base point.
kind: local-to-global
field: Ergodic Ramsey theory
status: proved
checked: CHECKED by reader for compactness, the product action, common denominator and null-set upgrade. Multidimensional Szemerédi and Weyl are cited.
source: §5 uniform witnesses https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/build/sections/palettes.tex#L501-L623 | §5 additive invariance https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Margulis-Platonov-conjecture-over-number-fields-September-23-2026/build/sections/palettes.tex#L624-L707
found: 2026-12-26
---

## Statement

PROVED · Let \(k\) be a number field with discrete additive group. For \(0<\delta\le1\) and a thick set \(D\subset k\) (containing a translate of every finite set), some finite \(F\subset D\) works for **all** probability-preserving \(k^2\)-actions and events of measure \(\delta\). For some \(s\in F\) the event intersects its translate by \((s,s^2)\) in positive measure. There is also \(r(\delta)\ge2\) so one may instead take \(F=\{u,2u,\ldots,ru\}\) for any given \(u\in k\).

Consequently if \(C\subset k\) and for each \(x\notin C\) an action and event of that fixed mass forbid every such positive return in \(C-x\), then \(C=k\) or \(C\) has zero upper Banach density. For a random \(C\) with equal point marginals and this property almost surely, \(C\) is almost surely empty or full.

## Why it works

PROVED · A failure of finite witnesses gives by compactness a positive spectral measure of mass \(\delta\) with trivial atom at least \(\delta^2\), all designated correlations zero. On translates of Følner sets inside \(D\) each nontrivial \(\chi_1(s)\chi_2(s^2)\) averages to zero. Average over \(M\) distinct shifts and square. For \(\chi_2\ne1\) every cross term contains a nontrivial linear character since multiplication by \(2(a-b)\) is onto. The squared limit superior is at most \(1/M\). For integer multiples pull back to a \(\mathbb Z^2\)-action via \((a,b)\mapsto(au,bu^2)\). Clear denominators of finitely many rational frequencies leaving less than \(\delta^2\) rational mass outside. CITED · Weyl kills all remaining irrational phases along those multiples. Both arguments contradict vanishing.

CHECKED · Any run of \(r\) in \(C\) extends in both directions. For positive upper Banach density and desired steps \(g_1,\dots,g_d\), use the finite multidimensional Szemerédi theorem (CITED) at a smaller density with box size \(N\). First divide all steps by \(L=\mathrm{lcm}(1,\ldots,N)\). An invariant mean finds a translate with dense pullback in the box. An \(r\)-grid of dilation \(\ell\le N\) extends along each axis indefinitely. Since \(\ell\mid L\), it contains a translate of all desired steps. Thickness contradicts the forbidden returns if any point is missing. Equal random marginals then equal the probability of fullness by dominated convergence along Følner sets and countability.

## Limits

PROVED · To require simultaneous returns of events of masses \(p_i>0\), use independent copies, so \(\delta=\prod p_i\). This asserts separate witnesses at a common time, not intersection on one sample. No effective scale is provided. The common-denominator argument fails in finite characteristic.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no quantitative use seen. Uniform recurrence offers no rate for decay and the product event can vanish in the cutoff limit.
