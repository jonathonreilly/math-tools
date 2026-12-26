---
name: Transporting uncertainty by a dominated suffix
does: Bounds endpoint separation from below using only consecutive marginal domination and uncertainty at one testing layer.
use_when: A bounded-width symmetric Markov chain forgets a distinguished component of its local marginals.
kind: local-to-global
field: Probability and metric embeddings
status: proved
checked: Codex checked prefix capacities and symmetrization by hand and constructed a growing-width obstruction. The cited Markov flow theorem was not re-proved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/L1-Embeddings-of-Graphs-of-Bounded-Treewidth-September-23-2026/paper.pdf §2.2, transport of uncertainty, §2.3, paired launch
found: 2026-12-26
---

## Statement

**PROVED** in the bag formulation, **CHECKED** chain version. Let $\rho$ be a finite positive mass times a finite Markov chain, with at most $w$ states per layer, binary endpoints $Y,Z$, invariant under simultaneous fixed-point-free layer involutions swapping the endpoint bits. At a layer $P$ before $Z$, let $\nu$ be any finite nonnegative measure on suffix paths from $P$ to $Z$. Require domination by $\rho$ on each consecutive suffix pair. Then
\[
 \rho(Y\ne Z)\ge C(w)^{-1}\sum_b\min_{i=0,1}\nu(P=b,Z=i).
\]
Here **CITED** Chlamtáč–Krauthgamer–Raghavendra, Theorem 4.4 as used in §2.2, bounds a feasible flow $0\to1$ by $C(w)\rho(Y=0,Z=1)$ when arc capacities are the chain's consecutive joint masses. There is no length factor.

For consistent complement-symmetric cut laws along a tree of bags of size $\le k$ with nonempty neighboring intersections and connected occurrence sets for every vertex, glue by independent conditional sampling down the tree. Use intersections as states and insert the *whole* testing bag as a layer. A common cut measure dominated on every suffix bag suffices, with $w=2^k$.

## Why it works

Conditionally on $P=b$, attach to the suffix the chain's own preceding path independently. Prefix masses fit because $\nu(P=b)\le\rho(P=b)$, and suffix capacities hold by hypothesis. If $q=\Pr_\rho(Y=0\mid P=b)$, mismatch mass there is $q\nu(b,1)+(1-q)\nu(b,0)$, at least the smaller mass. Restrict paths to the two mismatch orientations, complement one, and apply the flow bound separately. The two endpoint capacities add to the mismatch mass. No joint domination of whole paths is needed.

With threshold sweeps of $f\pm g$ agreeing on the testing bag and heights within the sweep interval, thresholds between the two values at $z$ give uncertainty at least $2|g(z)|$. Grouping by bag assignment and averaging with complements cannot decrease this bound.

## Limits

**CHECKED** width cannot disappear. Start uniformly on a cycle of $2n$ sites, $n$ even. Record the starting semicircle bit, the full starting site $P$, then $n/2$ simple symmetric steps, then the final semicircle bit. Translation by $n$ is the symmetry. For $\nu$ use one fair direction throughout the walk. Every consecutive marginal agrees, since the site stays uniform conditional on the direction. Given the start the two terminal sites are antipodal, so uncertainty is $1/2$. Under the chain, for signed displacement $S$ the mismatch probability is $\mathbb E|S|/n\le1/\sqrt{2n}$. This also embeds into bag laws for $2n$ a power of two by encoding antipodal sites as complementary bit strings and putting consecutive layers in one bag.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a uniform bound from local marginals alone.** A field slice has increasing state complexity. The cycle test rules out dropping that dependence even with perfect adjacent laws. A single bit mismatch lower bound also leaves the rest of the transfer spectrum uncontrolled.
- Excluded-minor flow versus cut bounds (2026-12-26) — **ARGUED, open.** Test whether bounded adhesion allows all intermediate states to be compressed while retaining a full testing assignment and a dominated suffix.

