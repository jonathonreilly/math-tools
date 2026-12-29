---
name: Haar bounds for a grid of raw link observations
does: Bound the entire density of a subdivided graph of observed links by the mixing costs of its chains.
use_when: Intermediate vertices have gauge freedom and each chain has many privately integrated links, even though different chains interact.
kind: decay-and-gaps
field: Compact group probability and lattice gauge theory
status: claimed
checked: Codex derived the conditional graph estimate and grid construction by hand. The spin sum is rederived from the library.
source: https://hexagonmath.org/2612.06694v1 §§3,6 motivates testing a partial observation. Uses LIBRARY line-holonomy-2026-12-26-b10.md, Why it works. The graph test is a separate extension.
found: 2026-12-26
---

## Statement

CHECKED by hand. On the four-dimensional periodic rectangular $SU(2)$ Wilson lattice use periods at least three, normalized Haar links and density proportional to $\exp(\beta\sum_p\operatorname{Re\,tr}U_p/2)$, once per geometric plaquette, $\beta>0$. Condition on all spatial links in one time slice. Observe a graph of raw spatial links in a **different** slice. Partition its edges into $m$ edge-disjoint oriented chains, possibly closed. Interior vertices are distinct within and across chains and meet no other observed edges. No interior vertex is a chain endpoint. Each chain contains at least $n$ different links, used once, with no two of these $n$ belonging to the same plaquette. There is no such restriction between chains.

Write $x=(4\beta/(4\beta+1))^n$ and $\delta=(1+x)/(1-x)^3-1$. With respect to independent Haar probability on the observed **raw links**, every such conditional density lies between $(1-\delta)_+^m$ and $(1+\delta)^m$. In particular any two starts give Hellinger affinity at least $1-m\delta$ on the observation. The affinity loss bounds the sum of the conditional losses through this entire prefix, when weighted as in the coverage report.

## Why it works

**CHECKED · Private links.** Freeze all but the chosen $n$ links of one chain. Their conditional law is a product. Each density is a translate of $e^{\kappa u_0}$ divided by its Haar integral on the quaternion sphere, with $\kappa\le6\beta$, since each incident half-trace is linear with unit coefficient vector. Inverting a link preserves this class. Fixed links in the product only insert unitary matrices in each representation.

In the irreducible of dimension $d$, the central scalar multiplier is $\lambda_{d-1}(\kappa)/\lambda_0(\kappa)$ in the harmonic notation of [plaquette moments](plaquette-moments.md). CITED the dimension-$d$ coefficients span spherical degree $d-1$ on $S^3$. The adjacent ratio $\lambda_{j+1}/\lambda_j$ is the mean $r$ of $s$ under density proportional to $e^{\kappa s}(1-s^2)^{j+1/2}$. Integrate the derivative of $e^{\kappa s}(1-s^2)^{j+3/2}$ to get
$$
 (2j+3)r=\kappa\,\mathbb E(1-s^2)\le2\kappa(1-r).
$$
Thus $0\le r\le 4\beta/(4\beta+1)$, with zero tilt interpreted by continuity. Multiplying matrices bounds the dimension-$d$ coefficient of the whole product in operator norm by $x^{d-1}$. CITED Peter–Weyl inversion now bounds the sup error by $\sum_{d\ge2} d^2 x^{d-1}=\delta$. The series converges absolutely. This is the line estimate from the library with the ratio retained.

**CHECKED · Pass to raw links.** For any nonnegative test of all products, freeze the complement for one chain, compare its product with Haar on both sides, and integrate the other variables. The resulting test no longer sees that chain. Iterate the inequalities in the original Wilson law. The chosen start is untouched. No joint independence of chains has been used. Now average a raw-link test over gauge rotations at the interior vertices. They preserve the conditional law and act transitively on each fibre of the product map by successively solving for the vertex rotations. The same averaging disintegrates independent Haar into those fibres. Thus the product-density bounds lift without a factor for each interior vertex. A closed chain needs a fixed base vertex, so no free conjugacy quotient was taken there. Taking the geometric mean of two densities proves the affinity bound.

## Limits

If an interior vertex has a side observation, fixing the product need not leave gauge freedom there. Two parallel chains with every rung observed can display a plaquette at every step. A sparse observation can miss all dependence in the joint law. For instance, two independent fair bits conditioned on their product in sign notation give uniform individual bits even when the pair determines the condition. Nothing in the smoothing argument rules out an abelian analogue.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED, worked for the following prefix, open for its complement. Use spatial axes $1,2,3$ with periods $L_i$ and $N=3L_1L_2L_3$. Pick $n=\lceil(4\beta+1)\log(32\cdot10^5 N)\rceil$ when $n\le\min_i L_i$. On circles 1 and 2 mark coordinates $0,n,\ldots,(\lfloor L_i/n\rfloor-1)n$. Observe all direction-1 links. Observe all direction-2 links at marked first coordinates, and all direction-3 links where both earlier coordinates are marked. Cut the first two types at the marks in their own direction, and base each third-direction loop at zero. These chains satisfy the hypotheses, even at a single mark. Each has length at least $n$, $m\le N$, $x\le e^{-n/(4\beta+1)}$ and $\delta\le32x$ for $x\le1/2$. The loss is at most $10^{-5}$. On periods $D$ or $2D$ with $\beta=O(\log D)$, $n=O(\log^2 D)$ eventually fits. For a vanishing loss replace $10^5$ by $10^5D$. The first omitted rung that completes a local square tests the limit of this proof. It has no long private chain. A proposed extension that freezes the other three edges and treats the last one as Haar fails already under a large aligned staple.
