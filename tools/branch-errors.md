---
name: Pathwise perturbation budget in a branching isometry
does: Sum local Hilbert-space errors by the maximum accumulated cost along one history.
use_when: Different branches reach their expensive steps at different times and retain orthogonal records.
kind: comparison
field: Quantum probability
status: proved
checked: Codex rederived the terminal projection and weighted Cauchy–Schwarz steps. The application-specific evolution is outside this check.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000094-sponge-quantum-indifferentiable/sponge-quantum-indifferentiable.pdf §9.8, Lemma 9.12, p. 23
found: 2026-12-22
---

## Statement

**PROVED** (core of Lemma 9.12). On a finite rooted history tree let terminal orthogonal projectors $P_l$ sum to the identity. At each node $h$ let $P_h$ sum those below it. Let $w_l$ be leaf probabilities and $w_h$ their sums below $h$. Suppose transported error vectors satisfy $e_h=P_he_h$, $\|e_h\|\le c_h\sqrt{w_h}$ with $c_h\ge0$, and every path has $\sum_{h\preceq l} c_h\le\delta$. Then
$$
 \left\|\sum_h e_h\right\|^2
 \le \delta\sum_h c_hw_h\le\delta^2.
$$
In particular two branching isometric evolutions compared by a linear map have final discrepancy at most initial discrepancy plus $\delta$ if each one-step intertwining error on the reference prefix state is bounded by its norm times $c_h$, and subsequent evolution preserves prefix records. The initial reference vector has norm one.

## Why it works

**CHECKED**. Telescope with a reference prefix and comparison suffix. Isometric transport preserves each local norm. The squared reference prefix norm equals the sum of squared terminal norms of its descendants. At each leaf use
$\|\sum_{h\preceq l}P_le_h\|^2\le\delta\sum_{h\preceq l}\|P_le_h\|^2/c_h$
after dropping zero-cost terms. Orthogonality sums the numerators back to $\|e_h\|^2$. Exchange the two finite sums for the final inequality. No independence or orthogonality of ancestral errors is needed.

## Limits

**CHECKED**. Coherent recombination can destroy the estimate. For $m$ equally weighted disjoint histories with unit cost, $m$ parallel vectors of norm $m^{-1/2}$ have sum of norm $\sqrt m$ if their records have been discarded. A bound on expected path cost alone cannot replace the maximum in the first factor.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for a partition of field histories by the first block exceeding a threshold. Test whether the error is measured in the original direct sum before integrating out that record, and whether the final observable is a contraction there. If merging histories introduces a volume factor, the advantage disappears.
