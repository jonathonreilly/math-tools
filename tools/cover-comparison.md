---
name: Integrated stability of signed covering sums
does: Control a partition ratio under local activity changes without dividing by a small signed partial sum.
use_when: Large-gradient sets must be covered exactly, and the complete density is positive even though its expansion has signs.
kind: comparison
field: Constructive statistical mechanics
status: proved
checked: CHECKED the deletion identities, measure factor and forest bound by hand. Geometric input for a gauge field is unproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §7.1–7.5, integrated covering comparison | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §8.4–8.7, signed recursion and common exceptional set
found: 2026-12-22
---

## Statement

**PROVED** in the O(3) endpoint class. The following **CHECKED** sufficient version makes the input from that class explicit. Work on finitely many sites with product probability \(dq\). A configuration \(q\) has a set \(D(q)\) of defects. Each of finitely many labels \(i\) has a nonempty fixed defect set \(J_i\), a complete site support \(P_i\), and size \(s_i\ge1\), \(|P_i|\le R s_i,\ R\ge1\). Weights \(k_i,\tilde k_i\) depend only on this support and vanish unless \(J_i\subset D(q)\). Include all eligibility tests in it. Labels with intersecting inventories must have intersecting supports. Define
\[
 \Xi(q)=\sum_{\substack{P_i\ \mathrm{pairwise\ disjoint}\\\bigsqcup_iJ_i=D(q)}}\prod_i k_i(q)
\]
as a sum over subsets, with empty product one. Define \(\tilde\Xi\) likewise. Require \(\Xi\ge0,\ 0<Z=\int e^X\Xi\,dq<\infty\), \(X\) real measurable. Write \(p_i=\|k_i\|_\infty+\|\tilde k_i\|_\infty,\ d_i=\|\tilde k_i-k_i\|_\infty\).

- Measurably partition the defects into nonempty groups on disjoint connected site sets \(E\). Each label covering a defect in a group touches its set. Sample replacements jointly once. Replacing any subset changes only those sites, removes exactly their defects, and leaves all labels disjoint from the changed sets unchanged. Keep the original groups through all edits.
- For each fixed collection of distinct such sets, let \(A\) be the configurations on which they occur, \(q'\) the simultaneous edit, \(n\) their total size. Require
\[
 Z^{-1}\int_A e^{X(q)}\,\mathbb E_{\rm edit}\Xi(q')\,dq\le e^{-\kappa n}.
\]
- Each of \(\sup_x\sum_{i:P_i\ni x}p_i e^{2s_i}\) and \(\sup_x\sum_{E\ni x} e^{-(\kappa-2)|E|}\) is at most \(1/(16R)\). Count all possible sets in the latter sum.

Then
\[
 Z^{-1}\int e^X|\tilde\Xi-\Xi|\,dq\le
 \exp\left(\sum_i d_i e^{2s_i}\right)-1.
\]
If also \(|\tilde X-X|\le h\) and \(\tilde\Xi\ge0\), writing the last bound as \(t<1\), the log partition ratio has absolute value at most \(h-\log(1-t)\).

## Why it works

**CHECKED.** In each covering join labels meeting the same active group. Each connected component covers every group it meets. Enlarge its support by those sets. Distinct components then avoid one another. Expand each component product as its old value plus its change. In every nonempty selection of changes, telescope each changed product with one marked \(d_i\) and all other factors bounded by \(p_i\).

Removing the selected groups leaves a base covering avoiding the selected supports. Expand avoidance by inclusion-exclusion over components hitting these supports. Its empty selection leaves the *complete* base sum at the edited configuration. Every nonempty selection consumes more groups. This terminates, and positivity now allows the integral bound for the union of consumed sets. Taking absolute values of the restricted sums at the start would lose that bound.

Use a deterministic spanning tree inside each component on labels and group sets, joining a later component to a component it hit in the previous generation. Color the two edge types. Contraction of internal edges recovers the generations from the marked roots. No label repeats since its nonempty inventory has been consumed. The encoding therefore costs no ordering factorial. For a node of size \(b\), two colors and two child types give a total child weight with descendant allowances at most \(4Rb/(16R)=b/4\). Summing unordered children costs at most \(e^{b/4}\le e^b\) by induction. Exponentiating distinct marked roots and subtracting the empty selection gives the bound.

**PROVED · How to get the edit input in §7.** Mark boxes with large average gradient, thicken their union, and refill selected components near a Lipschitz extension. If the fill density costs \(e^{hn}\), \(X(q)-X(q')\le-An+\theta\sum_{e\in I}Y_e(q')\) for a fixed stencil set of the edit, and \(E_\mu e^{\theta\sum_IY_e}\le e^{Bn}\), \(\mu=e^X\Xi/Z\), take \(\kappa=A-h-B\). Integrate the old sites out against probability after bounding the fill density. No inverse map is needed. For the near-unit \(\theta\), reflect interior stencils in tiles, then average over tile origins by Hölder. This is how the paper pays for boundary stencils.

## Limits

The O(4) predecessor controls the exceptional set under **both** laws. The integrated version requires a stronger edit estimate on just the base. The price is extensive for a uniform perturbation, local for a finite set of marked sources. I did not certify the endpoint construction or its choice of all scale constants. A geometric replacement that introduces even one unrecorded defect invalidates the recursion.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, high priority.** Take bad plaquettes as defects and links as edit sites in a positive blocked Wilson law. First prescribe the holonomy of a loop on the collar. In a bi-invariant metric a filling disk of \(m\) plaquettes each within \(t\) of identity forces the loop within \(mt\), by a product of conjugates. If an allowed collar violates this, exact local removal fails for that edit. Test this before any forest count. A topological sector or a winding label cannot simply be dropped. Even successful edits need a nonabelian scale estimate upstream.
