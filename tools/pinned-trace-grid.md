---
name: A product grid for a Wilson trace with two fixed holonomies
does: Sandwich a continuum of slice variables between finite four-cycle sums with a relative error from one-link oscillations.
use_when: Two independently adjustable loop holonomies can set the frame and fixing a tree leaves product Haar coordinates.
kind: decay-and-gaps
field: Lattice gauge theory and positive integral kernels
status: conditional
checked: Codex derived the comparison and Wilson specialization by hand. Lean checked scalar identities and cleared thresholds. The finite four-cycle bound is unproved.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bullock-przytycki-sikora.html §§4–5, CA 2.45–46 and 3.28 for the trace rule only. Derived here using LIBRARY loop-compression and coarse-transfer-loss as starting points.
found: 2026-12-28
---

## Statement

**CHECKED — product-space lemma.** Let \(K>0\) be square integrable between two finite products of probability spaces. Partition each coordinate into finitely many measurable sets and use product cells \(i,j\) on the two sides. Write \(Z=\|K\|_{\rm HS}^2\). Form the ordinary finite matrix
\[
 B_{ij}=\sqrt{Z^{-1}\int_{i\times j}K^2},\qquad Q=\mathrm{tr}((BB^t)^2).
\]
If within each joint cell changing coordinate \(l\) alone changes \(\log K\) by at most \(s_l\), set \(c=\sum_l s_l^2/4<1\), summing over **both** endpoints. Then
\[
 (1-c)^2 Q\ \le\ \mathrm{Tr}((KK^*)^2)/Z^2\ \le\ Q .
\]
One may drop the oscillation assumption for the upper bound.

**CHECKED — Wilson test.** Use SU(2) with probability Haar links and one factor \(\exp(\beta(\tau U_p-1))\) per plaquette, \(\beta\ge0,\ \tau=\mathrm{tr}/2\). In a periodic four-dimensional rectangle with even time length \(D\ge6\) and spatial lengths at least \(D\), put \(K_0=1+6\beta\) and
\[
 \delta=(12\pi)^2 K_0^3\exp(-(D-4)/(4eK_0)).
\]
Require \(\delta\le10^{-6}\). At times \(0,D/2\) prescribe two perpendicular straight spatial winding holonomies through the origin to be the quaternion units \(i,j\) respectively. Integrate over the other links as described below. Partition the remaining \(b=|E|-|V|-1\) independent spatial holonomies per face, where \(E,V\) refer to one spatial graph, by bins of width at most
\[
 h=1/(1000\sqrt b\max(1,\beta))
\]
in each of their four trace coordinates. Use \(B_{ij}\) equal to the square root of the **pinned** joint cell probability in this box. For the untwisted unpinned ratio \(R=Z_{2D}/Z_D^2\) with only the time direction doubled,
\[
 e^{-e_0}(1-c)^2 Q\le R\le e^{e_0} Q,\qquad
 e_0=8\log\frac{1+\delta}{1-\delta},\quad c=18 b\beta^2 h^2 .
\]
Thus \(Q\ge1699/1700\) in each of the four rectangles obtained by doubling axes in succession, always treating the next axis as time, suffices for the requested \(1/100\) bound.

## Why it works

**CHECKED — cell comparison.** On one joint cell use conditional product probability. For a coordinate section with range \([m,M]\), first and second moments \(u,v\) satisfy
\[
 (m+M)^2u^2-4mMv=((m+M)u-2mM)^2+4mM((m+M)u-mM-v)\ge0 .
\]
So variance is at most \(\tanh^2(s_l/2)v\le s_l^2 v/4\). Tensorize variance by exposing independent coordinates successively. Each martingale difference has squared norm at most the expected one-coordinate variance by conditional Jensen. Thus \(E K\ge\sqrt{1-c}\sqrt{E K^2}\) on the cell.

Compress \(K/\sqrt Z\) to the normalized indicator functions of the endpoint cells. Its matrix dominates \(\sqrt{1-c} B\) entrywise. Orthogonal compression contracts the Schatten fourth norm, and the four-cycle polynomial on nonnegative matrices is entrywise increasing. This proves the lower bound. Conversely expand the original four-cycle integral by four cell indices. Bound the trace of the product of four restricted operators by the product of their Hilbert–Schmidt norms (twice Cauchy–Schwarz, with operator norm at most Hilbert–Schmidt norm). Summing gives \(Q\).

**CHECKED — exact pinning convention.** The two lines have no common edge and meet only at the root. Delete their last edges and extend the remaining paths to a spanning tree. Use a gauge transformation equal to one at the root to make the tree identities. Each off-tree link becomes the holonomy of the based tree loop using it. Holding the tree links fixed, this changes the remaining independent Haar variables by left and right translations. The two deleted links in this gauge are the chosen holonomies. Fix them to the specified values and use product Haar on the other \(b\) links. This evaluates a continuous density, with no division by the probability of a point. For each remaining holonomy \(U=x+yi+zj+tk\), the four numbers \(\tau U,-\tau(iU),-\tau(jU),-\tau(ijU)\) are exactly \(x,y,z,t\) by [trace reconstruction](trace-anchors.md).

Let \(K\) now be the integral over the intervening half-period, including half of each endpoint spatial action. It is positive and symmetric by reflection, and invariant under independent endpoint gauge transformations. On the pinned face spaces \(Z_D^{p}=\int K^2\) and \(Z_{2D}^{p}=\mathrm{Tr}((KK^*)^2)\), where in the longer box one pins at all four half-period cuts. The product Haar calculation applies to this kernel, not to a postulated product Wilson marginal.

**CHECKED — price of pinning.** The [line density calculation](trace-bins.md) actually bounds the absolute deviation from Haar density by \(\delta\) conditionally on all other links. In a nonnegative test of any prescribed list of disjoint straight rows, condition on the complement of one row and compare its product to Haar, then repeat. The other products are unchanged during this integration. Continuity of the joint density follows by replacing the final link of each line by its product before integrating over the compact remaining variables. Therefore \(Z_D^{p}/Z_D\) lies between \((1-\delta)^4\) and \((1+\delta)^4\). The analogous bounds have exponent eight for \(Z_{2D}^{p}/Z_{2D}\). Taking the ratio gives the displayed \(e_0\). This argument compares ordinary Haar densities at the specified holonomies, without changing boundary conditions by a twist.

**CHECKED — mesh.** A single edge moves by at most \(2h\) in Euclidean quaternion norm inside a bin. At the endpoint of a half-period it occurs in four spatial plaquettes at half weight and one temporal plaquette at full weight. Holding the interior fixed costs at most \(6\beta h\) in log weight, also after positive integration. The cell lemma uses \(2b\) such coordinates, giving \(c\le18/10^6\). Hence
\[
 -\log R\le 1/1699 +36/999982+16/999999 <1/1500
\]
under the proposed test. The four costs enter with weights \(8,4,2,1\). [Lean source](../work/2026-12-24/b01/Pinned.lean) and log check the two variance identities, the four-factor expansion, telescoping and final rational comparison.

## Limits

Unlike the unpinned [affinity test](trace-bins.md), the frame is exact here. The mesh scales inversely with the square root of the number of free holonomies, yet the table remains enormous. The [averaged bound](averaged-trace-grid.md) improves the width at \(\beta>25/4\) by controlling a fourth moment. Neither comparison estimates the four-cycle sum itself. The line estimate requires enough length at the actual coupling. Forcing \(i,j\) is impossible inside one U(1) subgroup, although the abstract cell inequality works for any product space. The use of the Wilson action and its integral identities is by hand.

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), open for the full records.** Coarsen each pinned record to a binary event expressible as a union of cells. The resulting \(Q_{\rm coarse}\) is at least \(Q\) by the upper cell comparison applied to the finite matrix. Thus \(Q_{\rm coarse}<1699/1700\) kills this proposed sufficient test on that rectangle. In fact if \(Q_{\rm coarse}<e^{-e_0-1/1500}\) the equal per-axis budget itself fails. For two unbiased signs of correlation \(\rho\), \(Q_{\rm coarse}=1-\rho^2/2\). An absolute correlation \(1/25\) is enough to fail the proposed test. [Lean](../work/2026-12-24/b01/Averaged.lean) checks the two-by-two identity in squared probability amplitudes. Detecting no such correlation does not establish it.
- **ARGUED — integral transfer models.** In a different positive model check first that cell reference measures factor and that the sum of squared log oscillations stays small. A hard constraint coupling the coordinates can invalidate the variance step.
