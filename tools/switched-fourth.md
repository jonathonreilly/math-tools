---
name: Fourth-moment cancellation by switching block interactions
does: Reduce a centered four-list likelihood moment to label coincidences and first or mixed interaction costs.
use_when: Each list centers only if all links to other lists, including links inside proposal denominators, are removed consistently.
kind: concentration
field: Interacting path measures
status: proved
checked: Codex checked the switching expansion and supplied a shorter telescoping bound. Uniform collision estimates in the gas were not rederived.
source: OpenAI math, [§6, interaction switches](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-and-Momentum-Distribution-in-the-Dilute-Hard-Sphere-Bose-Gas-October-5-2026/build/sections/local-palm.tex#L330-L642), [§5, centered kernel and mixed differences](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/local-palm.tex#L221-L530), [§4, uniform marks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantum-Depletion-for-Fixed-Bounded-Repulsive-Potentials-October-5-2026/build/source/sections/paths.tex#L61-L145)
found: 2026-12-22
---

## Statement

**PROVED · Switching principle.** For a term in a fourth moment condition on a common tag, data and the exterior of the four changed lists. Merge lists sharing a changed label into blocks. For each pair $e$ of blocks put a binary switch on their interactions. Let $G(\sigma)$ be the integral of the **unnormalized** switched reference weight times the four switched centered factors, divided by the original positive union normalizer, held fixed. Assume that whenever a singleton block is isolated the integral factors with a zero factor from that block. Suppose all one-edge differences in the one-identification case have modulus at most $b_e$, and all two-distinct-edge differences in the disjoint case at most $b_{ef}$, uniformly over other switches. Count a triple label match as two identifications.

**CHECKED · Explicit bound.** With one identification, $|G(\mathbf1)|\le\sum_e b_e$. With no identification,
$$
 |G(\mathbf1)|\le\sum_{e<f} b_{ef}.
$$
For at least two identifications use a separate absolute bound. With at most a fixed number of slots, $O(M)$ choices per slot and joint weights bounded by the product of $C/M$ per slot, patterns requiring $j$ independent equalities carry $O(M^{-j})$ total weight. Thus uniform bounds $b_1,b_2,B$ for the one-difference, two-difference and absolute cases cost $O(b_2+b_1/M+B/M^2)$.

## Why it works

**CHECKED.** The paper expands on the Boolean cube. A shorter proof orders switches and telescopes from zero. With four singleton blocks, both the empty and every single-edge evaluation vanish. In each first difference turn the earlier switches off one by one until the difference is zero. Every mixed pair is paid once. With block sizes $2,1,1$ the empty graph already vanishes.

**PROVED · Realization.** For a reference with indicator $c$ against a product law $B$, tag indicator $h$, and normalized output kernel $k(o,z)dB(z)$ supported on $c(z)=1$, set $L(z)=\int c(o)h(o)k(o,z)dB(o)$. Then $\int c(L-h)dB=0$. Switch checks in the union numerator, latent inputs, generated paths and every success probability. With $p\ge1/2$, differences of $1/p$ cost a bounded multiple of the corresponding difference of $p$, plus products of first differences at second order. Two forced collisions on a tree can be integrated at its leaves conditional on its center. For a repulsive weight $w\in[0,1]$ expose a mark under joint density $\mathbf1_{u\le w}\,du$. Conditional on the paths it is uniform on $[0,w]$, and it stays fixed during the switch.

## Limits

**CHECKED.** Shared unchanged tags belong to the exterior. A new path with the same label belongs to its generating block. A common marginal failure probability does not give a product bound for two switches. This differs from single-label conditional centering with return weights. The paper averages one of the two collision costs before taking a supremum over the other.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a local estimate.** For four centered updates of a common seam, switch every interblock plaquette in both sampling and reweighting. First test a shared staple. If the two-difference cost is first order in the single defect, the proposed quadratic saving fails. Test separately whether gauge averaging removes the linear sector.
- **ARGUED · Bose critical fluctuations (2026-12-22), untested.** Check whether tags remain diffuse when paths are conditioned on the same exterior.
