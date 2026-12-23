---
name: Cluster swaps with identical Gaussian risk curves
does: Separate the injective and noninjective regimes of scalar Gaussian MMSE.
use_when: One hopes to identify a distribution from optimal denoising risk at every signal strength.
kind: counterexample
field: Estimation theory
status: proved
checked: none
source: 2612.27963v1 [Jose Antonio Lara Benitez, Theorems 1–2 and sections 1.4, 2–3](https://arxiv.org/html/2612.27963v1) [2026-12-18 L275–281](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L275-L281)
found: 2026-12-18
---

## Statement

For $G$ independent standard Gaussian define $M_X(s)=E[(X-E[X|\sqrt sX+G])^2]$. Inequivalent centered unit-variance countably supported real laws exist with identical curves on $s>0$, even allowing reflection and translation as equivalences. With one law finitely supported and the other compactly supported, equality on any infinite subset of positive strengths forces equivalence.

## Why it works

In log coordinates $e^xM_X(e^x)$ scaling translates the graph. Swapping equal positive masses of separated clusters makes signed corrections. Moment matching controls weak signals and separation controls strong signals.

## Limits

Countable support is not finite support. Smoothing both laws can conceal the ambiguity close to a Gaussian.

## Tried on

- Yang–Mills mass gap (2026-12-18): Failed as a general inverse principle. This is no compact-group counterexample. The positive pin budget needs size only.
