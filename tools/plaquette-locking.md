---
name: Obstruction to separating Wilson replicas by local partitions
does: At weak coupling every nonnegative plaquette partition permitting exact component swaps connects opposite slices with high probability.
use_when: An affinity lower bound uses only the probability of an exact switch along independent local flags.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand with Lean 4.37.1 for the integer inequalities only in work/LocalSwitch.lean
source: https://doi.org/10.5281/zenodo.25655930 §§3–4 pp. 3–6 for the trial idea only, Wilson argument below is original here
found: 2026-12-26
---

## Statement

CHECKED by hand here, pending independent review. This assertion is not in the source. Use the four-dimensional periodic rectangular lattice with even sides ≥4 and temporal period 2n. Let some spatial side be at least 2n. Take two independent SU(2) Wilson configurations U,V with probability Haar per positive link and one weight exp(−β(1−t_p)) per geometric plaquette, t_p half the real trace of its ordered holonomy. For each plaquette write the two-copy factor
\[
F_p=\exp(\beta(t_p(U)+t_p(V)-2))=\sum_{\pi}f_{p,\pi}.
\]
Here π runs over partitions of the four links. Terms are nonnegative measurable functions of the two copies on these links. For each block of π the corresponding term must be unchanged by exchanging the two copies on that whole block. Given U,V draw partitions independently with probabilities f/F. Join links in each block, taking the transitive closure across plaquettes. Call a plaquette locked when its partition has one block.

Let E mean that no component meets both sets of spatial links at times 0 and n. Uniformly over the decompositions, for β≥2^33,
\[
                 \Pr(E)\le 4^{-n}.
\]
The threshold is deliberately crude. This concerns the probability of one kind of exchange certificate.

## Why it works

**1. Charge each unlocked flag to a genuine cut.** Use the block containing the first link. For any of the seven possible nonempty proper subsets S containing it, write F^S for the weight after swapping those links. The terms charged to S sum to the same number before and after the swap, hence to at most min(F,F^S). Conditional unlocking probability is at most Σ_S min(1,F^S/F). No counting of the other blocks is needed.

**2. Randomize the relative gauge.** Put δ=2^{−20}. Call a plaquette bad in one copy if t_p<1−δ. Randomize the vertex gauges of V independently by Haar, leaving U fixed. This preserves the product law and bad indicators. For each proper cut, the mixed plaquette of the first copy is Haar distributed conditional on the original links. At a vertex where swapped and unswapped edges meet, exactly one incident factor involves that vertex gauge. The second mixed trace is at most one. On two good faces the original trace sum is at least 2−2δ. Unless the first mixed trace exceeds 1−3δ, the mixed sum is at most 2−3δ and the ratio is at most exp(−βδ). The normalized SU(2) trace is the first coordinate on the unit three-sphere. Its density (2/π)√(1−x²) is at most (2/π)√(2(1−x)). Integration from 1−3δ to 1 gives cap probability ≤(4√6/π)δ^{3/2}≤4δ^{3/2}=2^{−28}. Also exp(−βδ)≤2^{−28}. Thus the gauge-averaged unlock probability is at most
\[
 q+1_{\rm bad,U}+1_{\rm bad,V},\qquad q=14\cdot2^{-28}.
\]
For vertex-disjoint plaquettes the conditional gauge averages factor, using independent gauges and flag draws. The bad indicators still need joint control.

**3. Control arbitrary simultaneous bad faces.** Fix a face orientation. Mark a unit four-cube if any of its four parallel faces is bad. This event is invariant under reflection of the cube in any coordinate. Write A for all cubes marked, V₀ for the number of sites. For a set J of cubes,
\[
 \Pr(\text{all of }J\text{ marked})\le \Pr(A)^{|J|/V₀}.
\]
Here is the reflection proof. Split the torus into equal halves at opposite site planes. Given all links lying in those planes the interiors are independent and are mirror images in law. Each action term lies entirely in one closed half, and a reflected positive link may be inverted, preserving Haar and real plaquette trace. Cauchy–Schwarz bounds the square of a pattern probability by the product for the two patterns obtained by reflecting either half to fill the other.

To see dissemination, let h be the largest probability to the power 1/|J| over nonempty patterns. If h=0 there is nothing to show. Normalize each probability by h^{|J|}, including the empty pattern. The reflection inequality survives since the two new pattern sizes sum to 2|J|. Both reflections of any maximizer still attain normalized value one. Start with one marked cube in such a pattern. Reflect a half starting at the face of a filled interval along the first axis, containing the interval if it fits and otherwise contained in it. This doubles its filled length up to the whole period. Repeat on each axis, preserving the already filled rectangle. The full pattern attains one, giving the bound.

A face belongs to four cubes, so A costs at least βδV₀/4 in the one-copy action. Restrict every link to angle ≤δ about the identity for a partition lower bound. Haar mass per link is ≥δ³/20 by integrating (2/π)sin²θ, and each plaquette costs ≤8βδ². With four links and six plaquettes per site,
\[
 -\log Z/V₀\le 48βδ^2+4\log(20/δ^3)\le βδ/8 .
\]
Indeed 48δ≤1/16, the log term is below 260, and βδ≥8192. Thus P(A)≤exp(−βδV₀/8). For any specified parallel plaquettes choose the distinct cubes based at their starting sites. The probability all k are bad is ≤exp(−βδk/8)≤2^{−28k}. This does not assume independence of Wilson plaquettes.

**4. Cross a square.** For m vertex-disjoint parallel plaquettes expand the product of the bounds in step 2. Step 3 and independence of the two copies give
\[
 \Pr(\text{all unlocked})\le(q+2\cdot2^{-28})^m=2^{-24m}.
\]
Take a nonwrapping n by n array of space-time plaquettes from time zero to time n. A side-adjacent locked crossing joins the two slices since consecutive plaquettes share a link. Without such a crossing, an eight-neighbour unlocked path runs from left to right. To see this, adjoin a reachable bottom row and an unreachable top row. Mark all locked squares reachable by sides from the bottom. Edges separating reachable from unreachable squares have even interior degree and an odd number of endpoints on each vertical boundary, hence a boundary-to-boundary chain. Its unreachable neighbours are unlocked and meet by sides or corners. Erase loops and keep the first n distinct squares of the path starting on the left.

There are at most n·8^{n−1} such paths. One of four coordinate parity classes contains m≥n/4 squares of a fixed path, vertex-disjoint by construction. The union cost is ≤n·8^n·2^{−6n}≤4^{−n}. This proves the claim.

## Limits

The argument above proves an upper bound on the mass available to a particular shared-submeasure proof. It gives **no upper bound on the affinity**. On E, exchanging components touching time n preserves the flagged joint law and fixes time zero. The event is unchanged. For the two-copy law Q of both starts and both midpoints and midpoint swap τ, this yields Aff(Q,τQ)≥P(E). For a symmetric positive pointwise half-period kernel K, integrating the four factors gives Aff(Q,τQ)=Tr(K⁴)/(Tr K²)². See the existing replica-switch and slice-affinity library entries. The right side P(E) in that lower bound tends to zero, so this certificate alone fails. Reweighting, additional continuous rotations, signed decompositions, competing switches on different samples and interactions after block integration are outside the claim.

CHECKED kernel scope. [LocalSwitch.lean](../work/LocalSwitch.lean) and [log](../work/lean-final.log) check the seven-cut inequality on integer masses, the common-denominator arithmetic, constants and path count. The real inequalities are derived above. No Lean proof of the gauge, measure, reflection, topology or Wilson statements is claimed.

## Tried on

- Yang–Mills (2026-12-26), CHECKED by hand. For D even take 2n=D. Each of the four successive doublings has a spatial side ≥D. Even the first ratio cannot be certified near one by this event. The underlying test loses information already at a single plaquette. This does not close the broader approach of using conditional weight variance. ARGUED next test. Integrate interior links first and ask whether a mixed boundary face still contains a single independent Haar factor at a switch. If so, test for the same suppression before attempting contact amplification. See [sheet-affinity](sheet-affinity.md) for an obstruction even to adaptive exchanges that keep unordered straight products. The abelian circle has vanishing cap mass too, so the obstruction cannot distinguish mass generation.
