---
name: No sublinear jumps from a random joining inequality
does: Force stability under sublinear shifts without proving a differentiable asymptotic formula.
use_when: A monotone weight is known only up to constants and random prefixes can be attached injectively.
kind: rigidity
field: Renewal theory and self-avoiding walks
status: proved
checked: Codex checked the quiet-band contradiction and order of limits. Pair renewal estimates are accepted as inputs.
source: 237.02 common renewal blocks https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-honeycomb-chords-with-prescribed-boundary-endpoints-September-26-2026/build/sections/same-side.tex#L23-L92 · 237.02 regularity of the joining kernel https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-honeycomb-chords-with-prescribed-boundary-endpoints-September-26-2026/build/sections/same-side.tex#L128-L164
found: 2026-12-22
---

## Statement

**PROVED** (argument in scalar form). Let \(K_j\) be nonincreasing on positive integers with \(K_j\asymp j^{-\alpha}\), \(\alpha>0\). For every \(q\to\infty,\ q=o(j)\), suppose there is an integer shift \(Y\) and event \(G\) with \(j+Y\ge1\) on \(G\),
\[
 K_j\ge\mathbb E[1_G K_{j+Y}],\qquad
 \Pr(G^c)=o(1),\quad \Pr(Y\le-bq)\ge c,\quad
 \Pr(|Y|>Aq)\le C A^{-\delta}
\]
for fixed positive \(b,c,C,\delta\) and all sufficiently large fixed \(A\). Then \(K_{j'}/K_j\to1\) whenever \(j\to\infty,\ j'/j\to1\).

**PROVED** In the application \(K_j\) is critical half-plane arch mass at prescribed separation \(j\), \(\alpha=5/4\). Start independent sequences of irreducible bridges from both ports. Use \(\lfloor\sqrt q\rfloor\) common renewal blocks and their lateral difference. On total diameter below \(j/4\), glue an arbitrary joining arch above. The first common levels with exactly two crossings recover the prefixes. This yields the one-sided inequality without treating the final conditioned arms as independent.

## Why it works

**CHECKED** A fixed relative drop would give a loss \(\epsilon l^{-\alpha}\) across \([l-w,l+w]\), \(1\le w=o(l)\). Fix \(A\) so discarded tails cost less than a small fraction of \(c\epsilon l^{-\alpha}\). Between \(w\) and \(l\) choose geometrically separated \(w\ll q\ll l\). The intervals \([l+bq/4,l+(A+b+1)q]\) can be made disjoint, so one has variation \(o(l^{-\alpha})\). Start at \(j=l+\lfloor bq/2\rfloor\). Positive retained shifts lose at most this variation, negative shifts lose nothing and shifts below \(-bq\) gain the drop. The retained gain contradicts the inequality.

## Limits

The tail cutoff is fixed before choosing the band. This rules out jumps at relative scale tending to zero. It does not prove convergence of \(j^\alpha K_j\). A construction with a fixed loss factor below one in front of the expectation may allow jumps.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as a scale comparison. Apply only after proving monotonicity and a lossless inequality for a block observable with shifts of both signs. Temporal log-convexity for a fixed spatial box does not prove monotonicity for simultaneous changes of all four sides. Even continuity would leave the absolute size undetermined.
