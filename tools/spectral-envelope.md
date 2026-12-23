---
name: Dual spectral envelopes with uncertain correlators
does: Bound a smeared spectral integral by a pointwise kernel certificate.
use_when: Only finitely many positive-measure moments and an uncertainty region are available.
kind: bound
field: Lattice spectroscopy
status: tested-only
checked: Dec 5 scan identifies Monte Carlo inputs only
source: [arXiv 2612.04614](https://arxiv.org/abs/2612.04614) §§II.1–II.3, [2026-12-05 L17–21](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-05-luna.md#L17-L21)
found: 2026-12-05
---

## Statement

For a positive measure $\nu$, integrable target $f$ and kernels $K_i$, let $m=\int K\,d\nu$ satisfy $m=c+Bu,\ \|u\|_2\le1$. If $a^TK\ge f$ everywhere on the allowed support then $\int f\,d\nu\le a^Tc+\|B^Ta\|_2$. Minorants give the reverse bound with minus. This is the certificate used in the numerical approach.

## Why it works

Integrate the signed envelope before optimizing over the data region. For lattice exponentials put $x=e^{-E}$ and certify polynomial signs over the entire interval.

## Limits

A confidence region is not deterministic input. A small upper bound on a low-energy integral permits a tiny pole. A single channel may miss states.

## Tried on

- Yang–Mills mass gap (2026-12-05): Open. Test the envelope between sampling points and require rigorous uniform correlator errors. The worked QCD data cannot exclude a neutral state.
