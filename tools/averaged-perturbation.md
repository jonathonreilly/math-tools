---
name: Two-sided localization of random operator changes
does: Bound the norm of the mean change of a product of contractions quadratically in the sum of root support probabilities.
use_when: The same random environment can perturb many layers, but a fixed vector rarely lies in either affected subspace.
kind: comparison
field: Quantum information and operator theory
status: proved
checked: CHECKED by Codex by duality for arbitrary contractions and a trace counterexample. Source phase and complexity constants not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000021-shannonkem-from-random-codes/tex/reprogram.tex#L18-L33 unpredictable-input lemma, especially the projected inner product at line 27 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000024-eitherkem-decoding-or-lwe/tex/combiner.tex#L4-L12 cited use of the lemma
found: 2026-12-22
---

## Statement

**PROVED** in 000021 as the projected inner-product step for unitary layers, **CITED** by 000024. **CHECKED** contraction version. Work in finite-dimensional Hilbert spaces. Let \(T_i,\widetilde T_i(\omega):H_{i-1}\to H_i\) be deterministic and random contractions respectively. On a common probability space let orthogonal projections \(P_i,Q_i\) on input and output satisfy
\[
 D_i=\widetilde T_i-T_i=Q_i D_i P_i,\qquad
 EP_i\le p_i I,\quad EQ_i\le q_i I .
\]
No independence between layers is required. With products in time order, later factors on the left,
\[
 \left\| E[\widetilde T_n\cdots\widetilde T_1]-T_n\cdots T_1\right\|
 \le 2\sum_i\sqrt{q_i}\left(\sqrt{p_i}+2\sum_{j<i}\sqrt{p_j}\right).
\]
For \(q_i=p_i\) this is \(2(\sum_i\sqrt{p_i})^2\).

## Why it works

Fix deterministic unit input and output vectors. First telescope with the unchanged prefix and changed suffix. The root mean square error before layer \(i\) is at most \(2\sum_{j<i}\sqrt{p_j}\) since each unchanged input is deterministic. Now telescope the final matrix element the other way. The fixed output pulled back through the unchanged suffix has projected root mean square at most \(\sqrt{q_i}\). The changed prefix projected by \(P_i\) costs at most the parenthesis by the first calculation. Cauchy–Schwarz and \(\|D_i\|\le2\) finish. This second projection is what changes a square-root estimate into a probability estimate.

## Limits

The norm is **outside** expectation. For one random rank-one coordinate projection \(P\) in dimension \(d\), \(T=I,\ \widetilde T=I-2P\), the mean difference has norm \(2/d\), every realized difference has norm 2 and the absolute trace difference is 2. Projection probabilities for a special input alone are insufficient for a uniform bound. The source also treats transcript measurements and phases, which are outside this statement.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED failure before averaging the field, ARGUED for the direct phase route.** Try translations of a local defect in a time slab. Require the two projection inequalities on the whole relevant invariant subspace. A state supported where all translates are active makes the average projection norm one. This occurs for [the explicit all-negative plaquette configuration](../coverage/anthropic.md) and its neighborhood in the configuration space. If \(n\) grows like \(1/a\), equal support probabilities must be of order \(a^2\) for this bound even to stay finite. Neither a trace estimate nor nonabelian selectivity follows automatically.
- **Quantum dynamics with sparse disorder · ARGUED.** This is a finite-time stability test. It cannot establish many-body localization for arbitrary times by itself.
