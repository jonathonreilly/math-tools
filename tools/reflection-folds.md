---
name: Purification by size-biased reflection
does: Repeated reflection inequalities isolate almost all copies of each marked cell in long homogeneous runs.
use_when: A reflection duplicates defects and the usable local estimate needs a long empty neighborhood.
kind: local-to-global
field: Random-cluster interfaces
status: proved
checked: Codex, derived the change of measure, variance bound and stopping estimate by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Square-lattice-FK-interfaces-and-nested-loops-for-1-leq-q-lt-4-September-23-2026/paper.pdf §9 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Square-lattice-FK-interfaces-and-nested-loops-for-1-leq-q-lt-4-September-23-2026/build/sections/observable.tex#L1507 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/paper.pdf §9 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conformal-Limits-of-Critical-Square-Lattice-Random-Cluster-Interfaces-October-5-2026/build/sections/observable.tex#L1456
found: 2026-12-22
---

## Statement

**PROVED** (word part of the templates). Start with a finite nonempty word of length \(m_0\) on finitely many labels. At a split \(WV\), form \(WW^{\rm rev}\) and \(V^{\rm rev}V\), each weighted \(1/2\). One may also duplicate the whole word with an empty sibling. For any integer \(d\ge0\) and \(\epsilon>0\) there is a finite adaptive tree such that, **for each label**, the half-weighted mean count of its positions with all \(d\) neighbors on each side present and of that label is at least its initial count minus \(\epsilon\). Each label's total count is conserved in this mean.

In a multiplicative bound \(F(WV)\le\sqrt{F(WW^{\rm rev})F(V^{\rm rev}V)}\), nonnegative \(F\), these are exactly the weights on log costs. Separately, suppose extracting one of \(k\) favorable marks pays its local factor, preserves the remaining favorable marks and gives norm children with counts \(2k_-,2k_+\) on either side. Median extraction leaves arbitrarily little expected unextracted count at finite depth.

## Why it works

**CHECKED.** Bias a branch by its length. At length \(m\) choose prefix length \(j\) or its complement with probabilities \(j/m,1-j/m\). The density relative to half-weights telescopes to \(m_{\rm leaf}/m_0\). The frequency vector \(p\) is a bounded martingale. With \(D_j=\#_{\le j}-jp\), its expected squared increment is \(\|D_j\|^2/[j(m-j)]\). Choose the best of two consecutive interior near-halves for \(m\ge3\). Since their discrepancies differ by \(e_i-p\), away from pure vertices the variance is at least \(c/m^2\). Split a mixed pair in half.

Lengths change by bounded symmetric amounts with probability bias \(O(1/m)\). The conditional drift and variance of \(\log m\) are \(O(m^{-2})\). On finite \(\sum m^{-2}\), stopping at bounded accumulated variance gives convergence of \(\log m\) to a finite value, contradicting the sum. Thus the frequency limit is pure by finite total expected quadratic variation. At fixed large depth, at most \((2d+1)\) times the minority count plus \(2d\) positions are lost. Whole duplications dilute the end term in the biased law. Change weights back. For extraction the mean drops by one whenever the count is positive, so expected absorption time is at most the initial count and the median keeps the count bounded.

## Limits

**PROVED** in the FK application, geometric cuts also need alignment, finite wall gaps, and a strict saving after paying both exterior norms. The word lemma alone supplies none of those. Depth depends on tolerance and geometry and must be fixed before taking a mesh limit. I did not verify the wall geometry or exponent estimates.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Try reflecting a localized seam insertion into a long unmarked slab. First compute what happens to a winding seam under one admissible torus reflection. Stop if it is forced to meet its image, if only equal halves are legal, or if normalizing the children leaves area costs. A positive transfer operator alone gives no gain.
- **ARGUED · Self-avoiding walk scaling limit (2026-12-22), untested.** A route to isolating parafermionic defects would first need a positive reflection form for the marked ensemble. Test it on two incompatible boundary connectivities.
