---
name: Moment-dependent resolvent comparison
does: Convert a subcritical resolvent bound to uniform moment and logarithmic-series tails.
use_when: The resolvent diverges at the endpoint but positive moments stabilize.
kind: bound
field: Statistical mechanics
status: proved
checked: Scan author checked the spectral atom application. Source reports selected formal targets
source: 2612.31314 [Jinzheng Li, Yuqi Li, Yidi Qi and Hao-Yu Sun, §§5.2–5.5](https://arxiv.org/pdf/2612.31314#page=35) 2612.31314 [Theorem 6.1](https://arxiv.org/pdf/2612.31314#page=40) [verification repository](https://github.com/DavetheSlayer/3d-ising-formalization-evidence/tree/3c6e9293e33e4cb5f704ebbdc4cbae9515d0adb4) [2026-12-21 L181–203](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L181-L203)
found: 2026-12-21
---

## Statement

For a probability $\nu$ on $[0,1]$ with $\int(1-wx)^{-1}d\nu\le(1-w)^{-1/2}$ for $0<w<1$, $m_n=\int x^n d\nu\le1/\sqrt{n+1}$ for $n\ge1$ and $\sum_{n>N}m_n w^n/(2n)\le w^{N+1}/\sqrt N$ for $0\le w\le1,N\ge1$.

## Why it works

Take $w_n=n/(n+1)$. The derivative of $x^n(1-w_nx)$ is $nx^{n-1}(1-x)$, so $x^n\le[1+n(1-x)]^{-1}$. In the Ising application reciprocal fugacities fold to $w=\operatorname{sech}^2h$ and the zero circle maps to $x=\cos^2(\theta/2)$.

## Limits

Uniform convergence of smooth even terms permits a cusp at zero field. A positive atom at one contradicts the input.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed as a direct pressure import. Separate volume errors would cost order $D^4/\sqrt N$. The pointwise inequality still bounds a predictor moment by a resolvent. Restricting its variational supremum to a few functions gives a lower bound only.
