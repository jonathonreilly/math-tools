---
name: Forcing label marginals in a branching packing
does: Pack rooted trees with prescribed endpoint labels and simultaneous vertex coverage.
use_when: A flow funds endpoint choices but rounding must preserve both the label masses and coverage of other terminals.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked sink saturation and stripping, conditional on the cited packing theorem
source: https://arxiv.org/pdf/2612.40262v1 §8.1 Lemma 8.2 p. 24 and §8.2 p. 25
found: 2026-12-26
---

## Statement

PROVED · Extracted network step. On a finite digraph with root \(r\), use rational nonnegative arc capacities \(y\). Add a new source \(\rho\) with sole arc \(\rho\to r\) of capacity \(K>0\) and a new sink \(b\) with one incoming arc \(v_l\to b\) per label, capacities \(m_l\) summing to \(K\). Assume these augmented capacities themselves form a flow of value \(K\) (conserved at every original vertex). For each original vertex let \(d_v\) be any nonnegative lower bound on the augmented minimum \(\rho\)-to-\(v\) cut.

There is a weighted family of possibly nonspanning out-trees rooted at \(r\), total weight \(K\), using original arcs to at most their capacities. Each tree has one label \(l\) and contains \(v_l\). The label masses are exactly \(m_l\). Vertex \(v\) is present with mass at least \(\min(K,d_v)\).

## Why it works

CITED · The preflow packing theorem used on p. 24 gives source-rooted trees of mass \(K\), respecting capacities and covering each vertex up to the smaller of \(K\) and its min-cut when inflow dominates outflow off the source. CHECKED · The sink has cut value \(K\), so every positive-weight tree reaches it. Its unique entering edge selects a label. Total available mass equals total usage, forcing every entering edge to saturate. Remove the source and sink leaf. Parallel labels can be restored by proportional splitting. For two label classes of equal mass \(m>0\), pairing trees of weights \(u,v\) with weight \(uv/m\) preserves both marginals.

## Limits

Balance must be checked before applying the theorem. Tree coverage does not prescribe joint inclusion of arbitrary vertices. I did not prove the imported packing theorem or check all subsequent rounding losses.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen without a positive capacitated representation of the trace. Signed weights invalidate the saturation argument.
