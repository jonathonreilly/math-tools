---
name: Testing simultaneous dependence by a permutation cycle
does: Express a forbidden conjunction of digit dependencies as a finite family of bijectivity tests.
use_when: A symbol is represented by dependence on an input digit and several symbols may be active simultaneously.
kind: logic
field: Combinatorics of tilings
status: proved
checked: CHECKED by Codex — both the triangular inverse and an explicit collision by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-translational-tile-with-no-fully-periodic-tiling-in-dimension-three-September-23-2026/paper.pdf §3, Exclusion of simultaneous activity
found: 2026-12-27
---

## Statement

PROVED. Let $i$ run around a nonempty finite directed cycle of distinct indices, with predecessor $i^-$. Let $K_i,P_i$ be finite abelian groups, $U_i\le K_i$, $g_i:K_i\to P_i$. Call $i$ active if $g_i$ varies on some coset of $U_i$. At least one index is inactive iff for every $k\in\prod K_i$ and every choice of functions $d_i:P_{i^-}\to U_i$, the map below is a bijection of $\prod P_i$.
$$e\longmapsto \big(e_i+g_i(k_i-d_i(e_{i^-}))\big)_i.$$
The test can be imposed separately in every fiber of an external base.

## Why it works

CHECKED. An inactive index gives a translation independent of the preceding unknown. Solve there first and proceed around the cycle. Conversely choose $w_i,w'_i$ with $w_i-w'_i\in U_i$ and $\epsilon_i=g_i(w_i)-g_i(w'_i)\ne0$. At $k_i=w_i$, prescribe $d_i(0)=0$ and $d_i(\epsilon_{i^-})=w_i-w'_i$. Then $0$ and $\epsilon$ collide.

PROVED. For a graph with low inputs $k$ and useful outputs $g_i(k_i)$ use offsets with useful coordinates $e$ and low coordinates $(d_i(e_{i^-}))$. At fixed target input the source low coordinates are forced. Free lifts of the other coordinates then turn unique additive coverage into exactly this permutation test. Testing each forbidden tuple allows any choice from the surviving active sets.

## Limits

The $d_i$ must be arbitrary functions. Restricting them to homomorphisms may prevent the collision. Exclusion alone permits empty active sets. I did not audit every auxiliary dependence tile.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No use apparent. Nonunique weighted integration is essential in the gauge theory.
- Translational monotiling with prescribed local rules (2026-12-27) · ARGUED · Try encoding forbidden patterns on few cyclic factors. An empty activity set makes every exclusion vacuously true.
