---
name: Multiplicative comparison by favorable stopping cuts
does: Factors probabilities of long pinning events in separated regions with a cost per region instead of per pinned site.
use_when: An additive mixing error overwhelms the event probability, but a uniformly likely isolating cut can be found before observing the inside.
kind: comparison
field: Planar probability
status: proved
checked: CHECKED by Codex by conditioning on successful cut records and tracking the sign and label costs. Annulus bounds use cited inputs and were not independently established.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Gaussian-free-field-limits-of-weighted-integer-Lipschitz-heights-October-6-2026/paper.pdf §2, buffered circuits and separated rare pins | https://github.com/openai/math/blob/25d68c071b/preprints/The-Gaussian-free-field-limit-of-integer-Lipschitz-heights-with-two-arc-boundary-data-October-6-2026/paper.pdf §3, one obstacle and separated products
found: 2026-12-22
---

## Statement

**PROVED.** Use the triangular two-color law and \(x\) range of [wall splitting](wall-splitting.md) in the free plane limit or a free finite ambient volume containing the comparison collars. Take fixed \(k\) filled, simply connected, bounded neighborhoods with disjoint closures. The support of each event \(P_i\) stays a fixed positive distance inside its neighborhood with room for nested empty isolating collars. In it prescribe arbitrary \(B\) signs at finitely many sites and \(W=+\) on at most \(m_i\) connected subgraphs, including singletons. Keep \(m=\sum m_i\) fixed. Then
\[
 c\prod_i P(P_i)\le P(\cap_iP_i)\le C\prod_i P(P_i).
\]
The constants depend on \(x,k,m\) and the buffers, uniformly in mesh along the approximation, number of pinned sites and lengths of the connected subgraphs.

## Why it works

**PROVED, CHECKED.** For the next single-sign block of pins let \(p_*\) be its probability inside a deterministic outer cut of the favorable sign, retaining every previous interior constraint. Order gives \(P(A)\le p_*\). An exterior search finds a closer same-sign cut with probability at least \(c_0\) in a clear inner collar. On each successful record the unexplored inside has the exact cut law. Imposing this specific closer cut in the reference law only increases \(P(A)\) and produces that same inside law. Thus \(c_0p_*\le P(A)\le p_*\) uniformly over remote constraints. Comparing two such laws costs at most \(1/c_0\) per block even if \(p_*\) is tiny.

First interchange colors to compare all second-spin plus blocks. Convert those labels to equalities. Conditional on the first spins and statuses, each complementary component has an independent fair label, so restoring the labels costs a factor between \(2^{-m}\) and 1 jointly, and \(2^{-m_i}\) and 1 individually. With equality constraints common, add the two first-spin sign blocks per obstacle in turn, retaining the first block when adding the second. Finally restore the complementary labels. The proof makes at most \(3k\) single-sign comparisons and two rounds of label comparison.

**CITED / PROVED.** Appendix B obtains a uniform initial rectangle crossing by allowing either cell orientation, reflecting the mixed cylinder and exchanging colors after a stopped winding, then returning to the requested orientation above a new cut. It invokes the Glazman–Lammers crossing and renormalization implications for the circuit estimate. The two-arc companion uses that estimate at \(x=1\).

## Limits

A favorable circuit without a stopping rule may leak interior information. Keep the constants for *previous inside pins* in both laws. The result is a bounded ratio, with no claim that it tends to one. Costs can grow exponentially in the number of independently labeled components.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open as a comparison strategy.** Compare normalized nonnegative boundary insertions in separated physical collars. First seek a cut of probability bounded below that screens with bounded likelihood ratio for the whole insertion. Prescribing every continuous boundary link exactly gives probability zero. Even a bounded ratio needs a further mechanism to reach a small log defect or a strict contraction.
