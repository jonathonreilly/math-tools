---
name: Detecting boundary attachment from a conditional mean
does: Converts a one-point height mean into a probability of an attached crossing while integrating out closed islands.
use_when: High samples can lie on floating islands, so a one-point event does not certify a path from the prescribed arc.
kind: local-to-global
field: Planar statistical mechanics
status: proved
checked: CHECKED by Codex by deriving the mean inequality and testing why conditioning on a closed island would invalidate it. The full barrier construction for irregular domains was not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §8, attachment and upgrade in the retained middle | https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §6, clean-arc attachment
found: 2026-12-22
---

## Statement

**PROVED, input form.** In a bounded face of a connected bounding skeleton on a triangular mesh take integer heights \(K\) with nearest-neighbor differences at most one and conditional Gibbs weights proportional to \(x^{\sum|\nabla K|}\), \(1/\sqrt2\le x\le1\). Use a possibly random feasible skeleton trace with values at most \(k\), all occurrences of \(k\) on a designated patch, and fix an interior site \(z\). Trace only the dual contours at \(k-1/2\) entering from the skeleton. Call the cell of \(z\) high if it is on the high side after ignoring all unobserved closed contours, including a revealed high lip. Assume
\[
 E K(z)\ge k-\tfrac12-\epsilon .
\]
Then \(P(z\text{ in high cell})\ge1/2-\epsilon\).

For the attachment conclusion put the patch in a boundary strip of depth less than \(d/10\), \(z\) at depth \(3d\) in a box containing the strip. Assume except with probability \(\eta\) there are two lateral paths of height \(\le k-2\) from low skeleton to above \(3d\), bounding the patch on opposite sides. Require that they block lateral exits below \(d\) (with exterior continuation if necessary), and \(z\) can reach a barrier above \(2d\) inside the face. Then the probability of a path of heights \(\ge k\) from the patch to depth \(d\) in the box is at least \(1/2-\epsilon-\eta\). The conclusion transfers to a height law stochastically dominating the comparison law on this event.

## Why it works

**PROVED, CHECKED.** The two lips have exact heights \(k-1,k\). Each triangle hit has exactly one continuation. Exhaust boundary starts, revealing just adjacent heights. A closed contour cannot enclose a piece of the connected skeleton or a path attached to it. Erasing closed contours for the purpose of naming cells therefore preserves the recorded signs. The unexamined components retain their Gibbs laws. Compare their means with constant ceilings \(k-1\) in low cells and \(k\) in high cells. Thus \(E K(z)\le k-1+P(\text{high})\). Without attachment every exposed high lip starts at the patch and stays below \(d\) between the barriers. The deep route to a low endpoint puts \(z\) in a low cell. Subtract the barrier failure probability only at the end.

**PROVED application.** A synthetic trace uses the pair \([k-1,k]\) on a core and \([k-3,k-2]\) elsewhere. A favorable spin circuit meeting the core frees the complementary interior labels. Flipping them sends \(K\) to \(2k-1-K\). On failure, integrate the unfixed component labels before bounding the mean. Each fixed label contributes a potential difference of magnitude at most two and only boundedly many transitions are fixed. This bounds the signed error even when pointwise fluctuations grow. Narrowing the depth-to-width ratio makes both errors small.

## Limits

A fixed strip geometry must be resolved before iterating scales. Revealing the closed islands would change the ceilings available in the unexplored law. Conditioning on lateral success in the mean calculation need not preserve the flip symmetry.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use seen. A center-flux surface in four dimensions has neither ordered height lips nor this planar no-bypass argument.
