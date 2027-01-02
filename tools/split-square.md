---
name: Submodular homology cost from a split square
does: Certify that coordinatewise sorting lowers total homology dimension by checking only local changes in two positions.
use_when: A complex depends on an integer row and a decrement acts to the left while an increment acts to the right.
kind: comparison
field: Bordered Floer homology
status: proved
checked: Codex checked the order of the four corners, the unit shifts and the connecting-rank sign.
source: [Heegaard Floer homology under torus pinches and knot exterior replacements](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/torus-pinches.pdf) · §3 Lemmas 3.1–3.2 and Proposition 3.3 pp. 6–8, with (2.2)
found: 2026-12-29
---

## Statement

PROVED reduction. Let $X(a)$ be complexes over $\mathbf F_2$ with finite total homology for rows in a product of integer intervals, or fixed translates thereof. At $i<j$ let $X_{rs}=X(a+r e_i+s e_j)$ for $r,s\in\{0,1\}$. Assume a commuting square with arrows decreasing $i$ and increasing $j$, split degreewise in the following sense. In a common graded block decomposition the maps respect blocks, and on each block either the two horizontal maps or the two vertical maps are identities. For $E(a)=\dim H(X(a))$,
$$E(a\wedge b)+E(a\vee b)\le E(a)+E(b).$$
Thus sorting a finite array increasingly in every column lowers or preserves total row cost. Infinite rows are allowed when all four costs are unchanged by making the two rows agree outside one common finite window.

## Why it works

CHECKED. Blockwise elimination gives
$$0\longrightarrow X_{10}\longrightarrow X_{00}\oplus X_{11}\longrightarrow X_{01}\longrightarrow0.$$
Over the binary field summing the two paths gives zero. The middle cost equals the sum at the ends minus twice the connecting rank. This chooses the direction of the inequality. Telescope over disjoint increments from $a\wedge b$, then run the same comparator network on all columns.

PROVED implementation. With $U=uv$ the two semilinear arrows $V,H$ send $(u,v)$ respectively to $(UT^{-1},T)$ and $(T^{-1},UT)$. From layer $C(a_t)$ use $V$ to $D(a_t)$ and $T^{a_{t+1}-a_t-\kappa}H$ to $D(a_{t+1})$, requiring integral exponents. A decrement at $i$ multiplies the left tail by $U$, the central two layers by $u,UT^{-1}$, and the right tail by one. An increment at $j$ uses one, then $v,T$, then $U$. Nonidentity supports are disjoint even for adjacent indices. Common nonzero linear drift with bounded deviations and isolated acyclic tails gives the window in Lemma 3.1.

## Limits

Mere commutation does not imply the exact sequence. A zero-drift row may have no finite window. I did not verify the cited surgery pairing.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, untested. A comparison of two seam assignments would need the analogue of the signed four-corner inequality for log partition functions. A rank argument supplies no such sign for a heat trace. Test two neighbouring plaquettes with noncommuting boundary holonomies first.
- Degree-one Floer rank monotonicity (2026-12-29) · PROVED in the source for the normalized ranks under its graph-manifold pinch hypotheses. Extension beyond those pieces is open here.
