---
name: A common finite tag for countably many conditional laws
does: Upgrades marginal tests to tests robust to exterior selection using one finite conditional support across labels.
use_when: Changing a budget or scale leaves a finite list of possible local gluing rules but the exterior chooses which applies.
kind: local-to-global
field: Conditional probability on random surfaces
status: proved
checked: CHECKED here by conditional sampling, a minimum-weight bound and the independent-bit counterexample.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-Liouville-quantum-sphere-and-geometric-limits-of-FK-maps-at-q-equals-4-September-24-2026/main.pdf — §7, finite vectors of kernels, common alternative theorem and fixed-label tests
found: 2026-12-22
---

## Statement

**PROVED** (§7, abstracted). Work on standard Borel spaces. Given local data $L$, let $K$ be the random vector of conditional laws for countably many labels, varying with the exterior. Suppose that in a conditionally iid sequence of exterior extensions the number of distinct *whole vectors* is finite almost surely. Then the conditional law of $K$ given $L$ is supported on a finite random list $K_j(L)$ with weights $p_j(L)>0$. For any $\eta>0$ there is $\delta>0$ independent of label such that, at each fixed label $a$, drawing from **all** candidates yields
$$P(\text{some draw fails})\le\eta+\delta^{-1}P(\text{ordinary draw fails}).$$
The bad set may depend on $L$, the candidate and the label. Draws must have the prescribed conditional marginals given $L$. To include actual selected slots across patches, require the joint selected law to be the product of the selected kernels conditional on the full data.

## Why it works

**CHECKED.** A diffuse component produces infinitely many distinct observations almost surely. Infinitely many positive atoms would each eventually be sampled. Consequently the list is finite and can be indexed measurably, for example by mass with a Borel tie break. Choose $\delta$ so $\min p_j<\delta$ costs at most $\eta$. Else $\sum_j q_{j,a}\le\delta^{-1}\sum_jp_jq_{j,a}$ for conditional failure rates $q$. This permits arbitrary choice from a successful array.

**PROVED** the application retains the same local words and fillings, projected integer gluing types and binding boundary heights across the extractions. Budgets change what is read from a filling. The number of possible geometries must already be finite before reading the vector. The proof of that geometric finiteness and exact product disintegration was not independently verified.

## Limits

Finitely many choices separately for each label do not suffice. **CHECKED** independent fair bits choosing between two distinct point masses at each label give diffuse vector law. The bound is uniform in the tested label, with no simultaneous countable intersection. Absolute continuity preserves the support claim, while numerical failure estimates require quantitative density control.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for raw boundary data.** Vary a single boundary staple continuously. Even the single-link conditional density changes with the staple, producing infinitely many laws. A finite center label alone cannot encode this. An approximate version would need a covering bound uniform in the cutoff.
