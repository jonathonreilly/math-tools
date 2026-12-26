---
name: Positive selection before signed expansion
does: Reduce a weighted average to estimates on many simultaneous marks without multiplying the exceptional probability by an exponential.
use_when: A typical object has enough usable groups, but estimates are available only on monomials in their success weights.
kind: comparison
field: Probabilistic sieves
status: proved
checked: CHECKED by Codex by an independent Boolean polynomial expansion and allocation count. Uniformity of the sieve errors was not checked.
source: Extraction, successes and allocation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/build/sections/07-extraction.tex#L388-L610 | Prime extraction, random bans https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Prime-Predecessors-with-an-Even-Number-of-Prime-Factors-September-17-2026/build/sections/07-extraction.tex#L183-L252
found: 2026-12-26
---

## Statement

PROVED as two marking constructions. CHECKED finite selection rule. On a probability space take \(|f|\le1\), measurable \(s_i\in[0,1]\) for \(1\le i\le g\), and an upward-closed family \(\mathcal G\) of subsets. Given the object, toss independent coins of biases \(s_i\) and let \(S\) be the successful set. If \(P(S\notin\mathcal G)\le\eta\) and \(|E[f\prod_{i\in P}s_i]|\le\epsilon_P\) for \(P\in\mathcal G\), then
\[
 |Ef|\le\eta+\sum_{P\in\mathcal G}
 \left|\sum_{S\subseteq P,\ S\in\mathcal G}(-1)^{|P|-|S|}\right|\epsilon_P
 \le\eta+3^g\max_{P\in\mathcal G}\epsilon_P
\]
for nonempty \(\mathcal G\).

Concrete choices for counts of distinct labels in disjoint groups, \(0<q<1\), \(V_i>0\). A one-mark weight \(kq^{k-1}/V_i\) (zero at \(k=0\)) equals the sum over possible marks of \(1/V_i\) times the probability that all other labels survive independent bans of probability \(1-q\). For paired counts use the product of such weights, with \(q\) on one side and \(q/j\) on the side where each label can later be placed freely in any of \(j\ge1\) ordered slots. Multiply by a sufficiently small constant to make a probability, possible uniformly if the \(V_i\) are bounded below.

## Why it works

Discard failed sets under the positive law. Only then expand \(\prod_{i\notin S}(1-s_i)\). Supersets remain admissible. A coordinate can be a success, an expanded failure, or absent. For a threshold of at least one success the actual nonempty coefficients are just \((-1)^{|P|-1}\). The second choice compensates for \(k\) freely assigned labels in one group since \(j^k(q/j)^{k-1}=j q^{k-1}\). This requires the stripped tests to be invariant under all those placements. At \(k=2\) one gets \(j q\), avoiding a spurious factor \(j^2\) on the desired damping.

## Limits

With a nonnormalized positive measure multiply the exceptional probability by its mass. Prove typicality under this measure, before introducing any signs. A repeated prime of exponent two has \(\binom{j+1}2\) exponent allocations, so the second construction needs a separate squareful error. The ban identity counts distinct labels even then. The parity paper also drops macro factors bounded by one to get a majorant. It does not estimate a signed correlation by throwing away the signs.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, open). On a positive replica measure select separated slabs where a Wilson-specific local estimate works. First check a bound on the probability of too few such slabs and whether the monomial estimate beats its coefficient sum. Applying the rule to the absolute variation of an extensive sign expansion can lose the whole gain.
- Chowla correlations (2026-12-26, ARGUED, untested). Select a fixed density of occupied prime bands before inserting alternating signs. A qualitative exceptional estimate can then suffice.
