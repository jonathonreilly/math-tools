---
name: Lifting partition couplings by uniform shape matchings
does: Converts approximate covariance of random subdivisions into almost invariant group measures.
use_when: A piecewise map agrees with a rigid identification on each good atom but atoms of one shape recur many times.
kind: construction
field: Amenability and dynamics
status: proved
checked: Codex checked both coupling marginals, the endpoint convention and the layer-cake bound by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §§4.4–4.5, chart-edge coupling and shape matchings
found: 2026-12-28
---

## Statement

**PROVED** for polygon exchanges. **CHECKED** abstract version. Let a countable group $J$ of piecewise bijections have a countable collection of finite partitions with shape labels on cells. Cells of the same shape have unique allowed identifications, compatible with composition, and gluing any shape-preserving matching of two partitions gives an element of $J$. Let $P$ have a law on these partitions. For each $g$ of a finite set $K$ suppose two copies $P,P'$ of this law can be coupled so that except with probability $\epsilon_g$, $P'=gP$ and $g$ on every source cell is its allowed identification. Then one probability $\nu$ on $J$ satisfies
\[
 d_{\rm TV}(g\nu,\nu)\le\epsilon_g\quad (g\in K).
\]
For every subgroup $H\le J$ containing $K$ and every $\gamma>0$ some nonempty finite $A\subset H$ has $\sum_{g\in K}|gA\triangle A|/|A|\le2\sum_g\epsilon_g+\gamma$.

## Why it works

**CHECKED.** Choose one baseline per multiset of shapes. Match it uniformly to the sampled partition, independently within each shape. On success the baseline is shared and composition by $g$ is a bijection of the matching sets. On failure redraw the second matching uniformly. Conditional on either pair of partitions the marginal matchings are still uniform. Pass to $H$ by stripping a chosen right coset representative. Integrate the symmetric differences of the finite positive superlevel sets of the resulting mass function. Their integrated size is one and the integrated differences are the corresponding $\ell^1$ costs.

**PROVED** useful geometric implementation. For finitely many polygon translation charts, sample a mark bit and a barrier bit along each allowable line direction. Mark all transverse chart crossings in **both** configurations before making barriers. Force chart edges to be full barriers. Orient each line and activate a segment by its initial bit, evaluated on the side entered by its forward tangent (break ties by a transverse direction). The forward flag at the terminal point can use the next chart. Its image need not be the endpoint of the transported segment, which was forced separately. Suppress lines in a buffer wider than the maximum shift at the candidate cutoff. Global bit agreement then transports every complementary cell. If bit coupling fails with probability $\epsilon$ and each forced configuration fails with probability $\alpha$, take $\epsilon_g\le\epsilon+2\alpha$.

## Limits

A canonical order of equal shapes generally breaks equivariance. Unique identification can be relaxed only with an appropriate equivariant law for the internal symmetry. A pointwise probability of agreement is insufficient for all cells at once. The paper supplies the whole-field law separately.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed for geometric cells alone.** Matching a cut by shape does not preserve its Wilson weight. Hold the shape fixed and change a transverse link. Even one crossing plaquette can change trace. A match would need a measure-preserving identification of conditional fields.
- **ARGUED · Amenability of interval exchange transformations (2026-12-28), untested in general.** Test whether all prescribed discontinuities can be marked with small joint translation cost. The matching stage would then need only interval lengths.
