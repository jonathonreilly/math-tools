---
name: From vector decay to bond decay by two angle decompositions
does: Turn uniform vector decay for weakened O(4) couplings into exponentially small torus pressure losses.
use_when: A pressure derivative sees an even bond observable invisible to an odd-spin estimate.
kind: decay-and-gaps
field: Classical spin systems
status: proved
checked: Codex checked the reflection splitting, inheritance of association and boundary interpolation by hand. Twelve-step search not replayed.
source: https://zenodo.org/records/25653821/files/02_SU2_on_Anisotropic_Lattices.pdf?download=1 (Paper II pp. 63–71, equations (S1)–(S3))
found: 2026-12-26
---

## Statement

PROVED. On square tori of side \(n\ge4\), give unit three-sphere spins independent uniform prior and weights \(\exp(\beta_e u_i\cdot u_j)\) on nearest-neighbor edges. Assume \(\mathbb E u_i\cdot u_j\le C e^{-c\,d(i,j)}\) uniformly for every \(0\le\beta_e\le\beta_0\), in the original torus distance. Then the absolute covariance of two bond dot products is at most \(C'e^{-c'd}\) in the distance between their supports, with volume-independent constants. At uniform coupling \(0\le b\le\beta_0\),
\(0\le4\log Z_n(b)-\log Z_{2n}(b)\le C'' e^{-c''n}\).
The hypothesis holds at least for \(\beta_0<12/11\).

## Why it works

PROVED. Removing a labeled color path from the expansion leaves positive pairings. For a visit with \(j\) earlier visits, sphere integration costs at most \(1/(4+2j)\) after dropping residual pairs. Summing the four colors cancels the initial factor. The bound for distinct endpoints is the tail from their distance of \((\beta_0/4)^k B_k\), where \(B_k\) sums walks from zero of length \(k\) weighted by the product of \(2/(2+j)\) at arrivals, counting the start as visited. Lifting to the plane reduces repeats. Forgetting previous visits after a cut gives \(B_{k+l}\le B_k B_l\). Immediate reversals give \(B_k\le4(3+2/3)^{k-1}\) for \(k\ge1\).

CHECKED mechanism. For O(2) or O(4), condition on the absolute normal coordinate and the perpendicular parts. The normal signs are ferromagnetic Ising. Their averaged correlation is bounded by \(C(h+h^{-2}G_{ij})\), using uniform one-site marginals to remove small coordinates, where \(G\) is vector correlation. Optimize at \(h=G_{ij}^{1/3}\). This also bounds correlations with a bounded reflection-odd test.

PROVED. Split a circle into two signs times cosine and sine of a first-quadrant angle. Split a three-sphere into two circles times cosine and sine of another such angle. At each stage the conditional species are independent. The log angle density has nonnegative mixed derivatives by nonnegative bond means and covariances in the species, since derivatives in each species have common sign. For Ising this follows by the two-copy sign expansion, for circles by writing replica angles as sum and difference and obtaining squares. The angles are associated. The centered circle angle is odd under a swap, and the centered sphere angle splits into two odd terms by telescoping two coordinate swaps.

For associated variables bound covariance of Lipschitz functions by the sum of cross-covariances times individual Lipschitz constants, by adding and subtracting the functions from their linear Lipschitz envelopes. Cut conditional couplings outside balls of radius \(\lfloor d/5\rfloor\) around each bond. Restoring them costs a sum of covariances with crossing edges, bounded by the original sign or circle correlations by monotonicity. Each cut mean depends on its local angles with uniformly bounded individual Lipschitz constants because only incident couplings change. Repeat for the second split. Jensen gives a ninth-root cost and distances at least \(d/25-O(1)\), with polynomial counting losses. Finally cut a common box of radius \(\lfloor n/4\rfloor\) about one bond on both tori. Restoring its boundary costs exponentially little. Integrate the difference of bond means times \(8n^2\) from zero coupling. Positive transfer powers give the lower sign.

## Limits

ARGUED. Decay on the original graph alone does not cover the interpolation. External fields, negative bonds and arbitrary transported spin couplings can invalidate the comparison. No large-coupling or four-dimensional result follows directly.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Test the same conditioning on a single layer in a nonflat SU(2) background. A frustrated sign cycle invalidates the monotonicity step. Useful for the untwisted auxiliary spin input only. No estimate uniform along isotropic weak coupling.
- Two-dimensional O(4) mass generation (2026-12-26). ARGUED. A block version of the repeat penalty would need a convergent weighted sum beyond the present small-coupling interval. Open.
