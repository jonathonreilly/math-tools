---
name: Partition information lost in a current histogram
does: Test whether blocked-loop fits can identify a partition defect.
use_when: One observes current statistics separately on two geometries.
kind: counterexample
field: Lattice gauge theory
status: tested-only
checked: Dec 18 scan checked the rescaling obstruction
source: 2612.28122 [Tsuneo Suzuki, sections 8–9, especially (8.4)–(8.5)](https://arxiv.org/pdf/2612.28122#page=19) [2026-12-18 L59–61](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L59-L61)
found: 2026-12-18
---

## Statement

For weights of total mass $Z_G$ on geometry $G$ and any current statistic, multiplication by $a_G>0$ preserves its normalized histogram. It changes $2\log Z_G-\log Z_{G'}$ by $\log(a_G^2/a_{G'})$. In particular even an exact length fit proportional to $\exp((\log\mu-f_1)\ell-\alpha\ell^\eta)$ does not determine this contrast.

## Why it works

Normalization cancels each independent factor. Integrating at fixed current must retain the remaining conditional partition contribution.

## Limits

This is an identifiability obstruction for data. The fixed Wilson action has a specified normalization.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed for histograms alone. Restore common Haar normalization and the neutral-sector weights before using a blocked entropy fit.
