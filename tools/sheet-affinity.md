---
name: Affinity obstruction from incompatible edge assignments
does: Bound exchanged-record affinity by counting chains that require rare local witnesses on one of the two sides.
use_when: A swap may adapt to the sample but preserves unordered pairs of values on a grid.
kind: counterexample
field: Probability and lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand with the finite lifting inequality and path budget in Lean 4.37.1
source: https://doi.org/10.5281/zenodo.25655930 §§3–4 pp. 3–6 for the separated-witness idea only, exchange test and Wilson proof below are original here
found: 2026-12-26
---

## Statement

CHECKED by hand, pending independent review. On h≥1 disjoint square sheets of n by n faces (n≥1), draw an array X of ordered pairs of distinct marks on each edge from a probability μ. Distinctness is needed only almost surely within each edge. Use standard Borel spaces. The record R keeps the **unordered** pairs on all edges, and their order along the bottom and top rows of horizontal edges. Let τ swap the two marks in each top pair, leaving everything else fixed. Write Q for the record law.

Suppose for each face f there are events A_f and B_f in the original sample space. If R(Y)=τR(X), compare the two orders on each edge and give it a bit indicating reversal. On any face having both bits require A_f(X) or B_f(Y). For every vertex-disjoint set J of faces across the sheets assume
\[
 \mu(\bigcap_{f\in J} A_f),\quad\mu(\bigcap_{f\in J} B_f)\le 2^{-50|J|}.
\]
Then the Hellinger affinity satisfies
\[
 \operatorname{Aff}(Q,\tau_*Q)=\int\sqrt{dQ\,d(\tau_*Q)}\le4^{-nh}.
\]
Extra reported data are allowed if projection to this record commutes with the exchange.

**Wilson instance.** On the periodic four-dimensional SU(2) lattice take even sides ≥4, time length 2ns, and one spatial side at least 2ns, s a positive integer. Use independent copies of the probability with Haar link measure and plaquette weight exp(−β(1−t)), t half the real trace. Place a sheet at each of any h distinct transverse positions, with the two active coordinates running from 0 to ns in steps of s. A mark is a straight product of s links in one copy, oriented by its positive axis. The conclusion holds for
\[
 \beta\ \ge\ 2^{49}s^4(1+\log s).
\]
In particular even one sheet prevents high affinity if its unordered edge pairs are retained. For s=1 and cubic side D=2n take h=D². No independence of the sheets is assumed.

## Why it works

**Lift the affinity, keeping both marginal costs.** With λ=Q+τ_*Q let a,b be the two densities. Given z, independently draw X conditional on R=z and Y conditional on R=τz, weighting z by √(ab) dλ. This finite measure M on pairs has mass equal to the affinity. The conditional laws are needed only where both densities are positive. For any events A,B with respective conditional probabilities u,v,
\[
 M(X\in A,Y\in B)=\int\sqrt{ab}\,u v\,d\lambda
 \le\sqrt{\int a u\,d\lambda\int b v\,d\lambda}
 =\sqrt{\mu(A)\mu(B)} .
\]
The inequality uses 0≤u,v≤1. Bounding just one of the marginals can lose the needed exponent.

**Find the witnesses.** A side-connected bottom-to-top chain of constant-bit faces is impossible. Touching constant faces agree, yet the two boundary bits differ. The elementary interface argument in [plaquette-locking, step 4](plaquette-locking.md) gives a left-to-right chain of mixed faces using sides or corners. Keep the first n of a simple such chain. In each sheet fix the largest of the four coordinate parity classes along that prefix, breaking ties by a fixed rule. Their union has m≥nh/4 vertex-disjoint faces. For each fixed family of paths, split those faces in all 2^m ways between A on X and B on Y. The lifting inequality costs at most 2^{−25m} per split, even when witnesses in the two samples are dependent. There are at most (n·8^n)^h path families. Thus the cost is at most
\[
 (n\,8^n)^h\,2^{-24nh/4}\le 4^{-nh}.
\]

**Check the two Wilson hypotheses.** Let δ=2^{−36}. A_f means at least one of the 14 nonconstant copy assignments around the coarse face has trace t≥1−δ. B_f means the first copy has t<1−δ. A mixed face of the comparison makes the first output plaquette a mixed input plaquette, giving the required disjunction. Ties of edge marks have zero probability by absolute continuity and independence.

For A, independently Haar-randomize the gauge at every vertex of copy two. Straight products transform only at their endpoints. A mixed assignment uses the second gauge just once at some corner, making its product Haar conditional on the original array. Vertex-disjoint faces use disjoint randomizations. With Haar density (2/π)√(1−x²) for t, the chance per face is ≤14·(4√2/(3π))δ^{3/2}≤2^{−50}, uniformly before integrating the original fields.

For B, put η=δ/s⁴. With the unit-quaternion chord distance, a loop of trace t has distance √(2(1−t)) from the identity. The boundary of a coarse face is a product of conjugated elementary loops, by adjoining successive rows of tiles and cancelling common edges. The distance is bi-invariant and subadditive. If every one of the s² small faces has deficit ≤η, the boundary has deficit ≤s⁴η=δ. Thus each B needs at least one elementary bad face.

Here is the simultaneous estimate used in [plaquette-locking, step 3](plaquette-locking.md), with its constants adjusted. For k specified distinct elementary faces of this orientation the probability that all have deficit >η is ≤exp(−βη k/8). Indeed the unit cubes at their base points are marked. Reflecting in opposite site planes and applying conditional Cauchy–Schwarz spreads this pattern over the volume V with exponent k/V. A fully marked volume has action ≥βη V/4. Confining each link to angle η gives
\[
 -\log Z/V\le48\beta\eta^2+4\log(20/\eta^3)\le\beta\eta/8.
\]
Here 48η≤1/16, the logarithmic term is ≤320+48 log s and βη≥8192(1+log s). Taking the union over the s² choices per coarse face costs at most (s² exp(−βη/8))^k≤2^{−50k}. No assumption on the density of a renormalized action enters.

## Limits

The endpoint-only affinity can be much bigger. Projection **increases** affinity by Cauchy–Schwarz. This result constrains exactly what a certificate can retain. It does not bound the Wilson trace ratio from above. It allows arbitrary hidden variables and adaptive swaps preserving the unordered record. A continuous change of the two marks, gauge fixing before recording them, or projection down to the ends alone can evade it. The stated threshold is a sufficient condition with a large constant.

CHECKED [finite proof](../work/SheetAffinity.lean) and [kernel log](../work/sheet-2.log). For rational masses on the two sides, rational conditional probabilities and rational lower approximations of each square root, splitBound proves the scaled inequality for a specified split. allSheets checks the union cost. Disintegration, path existence, Haar integration and the Wilson estimates were checked by hand only.

## Tried on

- Yang–Mills (2026-12-26), CHECKED by hand. Any success submeasure bounded by Q and τ_*Q has mass ≤4^{−nh}. This applies even if the edge choices use the entire sample. Also, if w≥0 has Q-mean one and wQ is τ-invariant, then E_Q w²≥4^{nh}. Indeed with density c=wa of the invariant probability, ∫c²(1/a+1/b)/2=E_Q w². Cauchy–Schwarz gives 1≤E_Q w²·∫2ab/(a+b)≤E_Q w²·Aff, on the common support. This tests the conditional-weight approach in the library entry replica-switch-2026-12-26-b08. The large variance is for conditioning on the whole record. More precisely let H be the record with all unordered pairs erased. Conditional expectation onto H preserves invariance under the induced endpoint exchange. If E[(E[w|H])²]≤1501/1500, the law of total variance forces E Var(w|H)≥4^{nh}−1501/1500. A small variance after conditioning on **only** the ends remains open. Reject an exact exchange that keeps these pairs at any fixed blocking length in lattice units. Test a genuinely gauge-invariant record next.
- Latent pair recovery, ARGUED. If local observations distinguish a mixed assignment from two coherent ones, test the simultaneous error exponent. A shared latent error across many faces can defeat the product bound.
