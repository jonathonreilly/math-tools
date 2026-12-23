---
name: Transport of conditional laws with a shared error budget
does: Bound the advantage of selecting an exceptional event from many alternatives by a single sum of squared changes.
use_when: A union bound over locations loses the volume, and the change at each location can be charged to disjoint parts of the same reference state.
kind: comparison
field: Coupling and probability
status: proved
checked: CHECKED by Codex by completing a square and testing a duplicated charge and a near-tie example. Lean checked the rational example. The quantum hybrid estimate is imported.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000011-bitcoin-upgrade/appendices/h-second-preimages.md#step-2-plant-second-preimages Appendix H, steps 2–3, equations (1)–(2)
found: 2026-12-22
---

## Statement

**PROVED** in 000011 in a product setting. **CHECKED** measure version. On a probability space let \(L_j\) be events, \(0<P(L_j)<1\), \(r_j=P(L_j)/P(L_j^c)\le r<1\), for finitely many \(j\). For each \(j\) couple \(X\) of the original law with \(X_j\) such that
\(\mathcal L(X_j\mid X\in L_j)=\mathcal L(X\mid X\notin L_j)\).
Take measurable square-integrable amplitudes \(a_j\), with
\[
 R=E\sum_j1_{L_j}(X)|a_j(X)|^2,\quad
 W=E\sum_j1_{L_j^c}(X)|a_j(X)|^2,\quad
 D^2=E\sum_j1_{L_j}(X)|a_j(X)-a_j(X_j)|^2 .
\]
Then \(\sqrt R\le\sqrt{rW}+D\) and \(R-W\le D^2/(1-r)\). The couplings need not be independent. Conditional versions hold fiber by fiber with the same upper bound on the odds.

## Why it works

Transport the second squared norm. Each term becomes \(r_j E[1_{L_j^c}|a_j|^2]\). Use the triangle inequality in the direct sum of the weighted \(L^2\) spaces. Completing the square leaves
\[
 (\sqrt{rW}+D)^2-W=D^2/(1-r)-
 (\sqrt{(1-r)W}-D\sqrt{r/(1-r)})^2 .
\]
The saving is real if all changes use **one** reference run. For instance, if each squared difference on \(L_j\) costs at most \(C\sum_{i\in B_j} e_i(X)\) with nonnegative charges and incidence at most \(b\), then \(D^2\le Cb E\sum_i e_i\). The source generates a nonempty set of hits by conditioning independent flags on at least one hit, leaving misses conditionally unchanged. A cited state perturbation estimate charges disjoint sets in the original run.

## Limits

Selection probabilities also require \(\sum_j|a_j|^2\le1\). In an interacting law a naive local replacement usually changes the boundary marginal. If all \(B_j\) are the same singleton the incidence factor is the number of events. The denominator degenerates as \(r\) tends to one. I did not check the source's oracle model or numerical bounds.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED failure for a single center sign, ARGUED for blocks.** Condition on the exterior of disjoint blocks and try to pay exceptional-block amplitudes from one Dirichlet energy. First check conditional odds and how often a link is charged. The exact diagnostic in [coverage](../coverage/anthropic.md) rules out replacing a uniform odds hypothesis by unconditional rarity alone. The example already has gauge-invariant amplitudes. An energy comparison would have to use more structure.
- **Three-dimensional Ising critical behavior · ARGUED.** A possible way of counting pivotal regions without multiplying by the volume. At a symmetry point with equal odds it gives nothing.
