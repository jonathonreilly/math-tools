---
name: Split local energy on exceptional events
does: Exploit opposing locations of gradient energies when comparing two block scales.
use_when: Two quadratic energies are large but their active configurations scarcely overlap.
kind: comparison
field: Probability
status: proved
checked: none
source: Hexagon 2612.05312v1 [Yuichi Yoshida, Theorem 1, Propositions 3–4](https://hexagonmath.org/pdf/2612.05312v1#page=7) [2026-12-21 L131–152](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L131-L152)
found: 2026-12-21
---

## Statement

Let $H=\sum_i D_i$ with orthogonal projections on $L^2$, $Hf=m$, $E(g)=\sum_i\|D_i g\|^2$. Suppose events $A_i$ satisfy $\sum\|1_{A_i^c}D_i f\|^2\le\epsilon E(f)$ and $\sum\|1_{A_i}D_i F\|^2\le\delta E(F)$. Then $|\langle m,F\rangle|\le(\sqrt\epsilon+\sqrt\delta)\sqrt{E(f)E(F)}$.

## Why it works

Write the pairing as a sum of gradient products and split each after differentiating. Each Cauchy–Schwarz estimate now has a small factor. The critical planar Ising application averages shifted bands to make the coarse trial insensitive to rare fine gradients.

## Limits

Small event probability alone does not bound energy there. The source needs rarity conditional on both inner and outer regions.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. The Ising application proves slowdown. To lower bound a Wilson redraw loss, first identify where the specific prediction varies. A high probability of regular staples is insufficient.
