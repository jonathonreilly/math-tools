---
name: Local stress replacement for rotation invariance
does: Deduce Euclidean invariance of a planar scalar law from integration by parts and reflection positivity.
use_when: The infinitesimal rotation has a singular stress tensor but test supports can be separated.
kind: rigidity
field: Constructive field theory
status: proved
checked: none
source: [arXiv 2612.26637](https://arxiv.org/abs/2612.26637) Thm 1 and Prop 6, [2026-12-16 L17–23](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-16-luna.md#L17-L23)
found: 2026-12-16
---

## Statement

Let $\mu$ on real tempered distributions on $\mathbb R^2$ be translation invariant, invariant and reflection positive in both coordinate axes. Mollify by a radial nonnegative smooth compactly supported unit integral kernel equal to 1 near zero. Assume Wick powers through degree three, renormalized with the mollified $(1-\Delta)^{-1}$ Gaussian variance, converge locally in $L^p(\mu;B^{-\kappa}_{\infty,\infty})$ for every finite $p\ge1,\kappa>0$. For $\lambda>0,a\in\mathbb R$ require $E D_hF=E[F(\phi((1-\Delta)h)+(\lambda{:}\phi^3{:}+a\phi)(h))]$ for every smooth compact test $h$ and bounded smooth cylinder with bounded derivatives. Then $\mu$ is Euclidean invariant.

## Why it works

Apply the Ward identity a second time off the test support. This produces local square-integrable symmetric traceless stress representatives, odd under reflection in exactly one tensor index. Reflection positivity suppresses the distant cutoff shell.

## Limits

A formal distributional identity alone gives no square-integrable representative or vanishing shell flux.

## Tried on

- Yang–Mills mass gap (2026-12-16): Open. For O(4), test the gauge Ward identity, reflection parities and far-shell estimate separately. Even successful rotation recovery leaves the gap open.
