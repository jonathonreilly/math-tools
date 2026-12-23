---
name: Determinant-maximizing extension
does: Pairwise decodability on a fixed marginal selects one universal record before the requests are known.
use_when: Compatible witnesses depend on the request and endomorphisms cannot increase volume.
kind: rigidity
field: Quantum foundations
status: proved
checked: Full rank, equality and purity arguments by Codex (hand check)
source: https://hexagonmath.org/2612.05804v1 §§2–3, Lemmas 2–3 and Proposition 4, pp. 3–5
found: 2026-12-22
---

## Statement

PROVED. Let $V$ be a finite-dimensional ordered real state space with compact spanning base $\Omega$ cut out by $u=1$ and fixed relative-interior state $\rho$. Use a compact bipartite base on $V\otimes V$ containing products, with positive marginals. Write $E$ for the fibre of first marginal $\rho$ and $L_\eta b=(I\otimes b)\eta$. Channels preserve the base, surjective channels have physical inverses, and binary instruments (two positive events summing to a channel) admit precomposition. Assume for every $\sigma\in E$ and positive pair $z_0+z_1\in E$ there are $\omega\in E$, a channel $T$ and an instrument $B_i$ on the second copy sending $\omega$ to $\sigma$ and to $z_i$ respectively.

Every maximizer $\eta$ of $|\det L_\eta|$ in $E$ realizes every such pair by a unique instrument. It is pure exactly when every instrument summing to identity has constant branch probabilities on $\Omega$.

## Why it works

CHECKED. Average products of vertices of a small full simplex centered at $\rho$ with a second normalized basis. The correlation map is invertible. Ask for the maximizer first. Since $L_\eta=L_\omega T^*$ and $|\det T|\le1$ by base volume, equality forces surjectivity. Use $B_iT^{-1}$ and invertibility of $L_\eta$ for uniqueness. A split of $\eta$ corresponds to a refinement of identity. Each branch on a pure state is a multiple of it. Constant probabilities make these multiples common on a spanning set. Reverse the argument for the converse.

## Limits

Physical inverse availability is essential. The determinant may vanish for a boundary marginal. I did not check the classification into matrix cones.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. Selecting a state by determinant gives no dimension-independent second eigenvalue estimate.
