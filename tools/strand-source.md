---
name: Signed error along a moving deleted vertex
does: Replace the total signed source of an isolated moving hole by an endpoint difference and integrated forcing.
use_when: A heat comparison loses edges and simultaneously transports values at jumps.
kind: comparison
field: Parabolic equations on evolving graphs
status: proved
checked: CHECKED here by summing the missing bonds and checking conservation at a permutation seam
source: [Family 271, §6, signed source identity and block estimates](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-first-lattice-correction-to-Blochs-law-October-5-2026/first-lattice-correction-bloch-law.pdf)
found: 2026-12-22
---

## Statement

PROVED in the slot graph. On a time block $[u,v]$ track one deleted slot $Z_s$ with all its neighbours present and no other deletion at its seam site. Take a piecewise differentiable free profile $\varphi$ satisfying $\partial_s\varphi=L\varphi-\gamma$ between finitely many operations, $L\varphi(i)=\frac12\sum_{j\sim i}(\varphi(j)-\varphi(i))$ on an undirected graph. Assign to this deletion the actual-minus-free sources

- $\frac12(\varphi(j)-\varphi(Z_s))\,ds$ on each present neighbour $j$,
- at a swap of the deletion from $i$ to $j$, the transported value $\varphi(j)-\varphi(i)$ at $i$ for a continuous free profile,
- at a seam, the transported pre-seam present profile minus the post-seam restriction. The present transport preserves its sum and the full free seam preserves the full sum on this site.

Then their signed total is
\[
\varphi_v(Z_v)-\varphi_u(Z_u)+\int_u^v\gamma_s(Z_s)\,ds .
\]
Use the endpoint values on the sides that include exactly the operations assigned to the block.

## Why it works

CHECKED. The smooth total is $L\varphi(Z_s)$, hence the time derivative along each stationary segment plus forcing. The seam difference of present sums is the negative difference of the omitted values in the opposite order. Every jump therefore completes the same telescoping sum. If the path returns and the profile is stationary with zero forcing the signed total vanishes even with arbitrarily many jumps.

## Limits

This controls the constant component only. For a varying test subtract its value at an anchor, then pay oscillation times total variation on the difference. Adjacent deleted slots invalidate the single-strand formula. I did not check the rarity estimates for interacting strands.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. Compare a transported colour defect with a smooth trial on a blocked lattice. Follow one plaquette loop first. A returning vector acquires the holonomy, so scalar cancellation does not extend to open colour indices. A usable version must bound precisely that residue without a volume cost.
