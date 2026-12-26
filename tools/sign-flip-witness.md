---
name: Recovering cluster signs by a measure-preserving flip
does: Forces a random cluster to have positive witness mass and identifies its sign in a joint limit without continuity of restriction to random sets.
use_when: Unsigned supports converge but decorations might be lost or several discrete components might merge.
kind: rigidity
field: Random geometry and Gaussian multiplicative chaos
status: proved
checked: CHECKED by Codex by a two-sample null-event argument and closedness of measure domination. Signed isomorphism, chaos convergence and reconstruction are cited inputs.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-joint-scaling-limit-of-critical-Ashkin-Teller-currents-October-6-2026/main.pdf §8, one-sided forcing by an outermost excursion, and §9, visible partition
found: 2026-12-22
---

## Statement

**PROVED, input form.** Suppose a countably labeled family of random disjoint cluster supports \(C_i\) has independent fair signs given unsigned data. Labels are chosen without using the signs. A field \(h\) changes by a nonzero distribution when a selected sign alone is flipped (for example it has a signed sum representation with a nonzero component measure). Suppose \(h=R(M^+)\) almost surely for a measurable reconstruction map. Here \(M\) is an unsigned positive locally finite measure, \(0\le M^+\le M\), unchanged off a flipped cluster by its flip, with restriction to each \(C_i\) equal to \(M|_{C_i}\) for positive sign and zero for negative sign. Then \(M(C_i)>0\) almost surely for all present labels.

In a joint weak limit of locally finite measures and discrete sign bits, suppose the retained prelimit restricted measure \(\mu_{n,i}\) converges jointly to \(M|_{C_i}\) and is dominated by \(M_n^+\) or \(M_n-M_n^+\) according to the bit. Assume the total and positive measures converge jointly to \(M,M^+\) in the above coupling. Every limiting bit is the canonical sign.

## Why it works

**CHECKED.** The flip preserves probability. Intersect the full-probability reconstruction events for the original and flipped samples. If the chosen cluster has zero mass then \(M^+\) is unchanged. Reconstruction would give identical fields in contradiction with the nonzero change. Countably many labels cost no exceptional mass. For the second assertion measure domination is closed under vague convergence by testing nonnegative continuous compactly supported functions. The wrong sign would force a nonzero restriction to be dominated by a measure zero there.

**CITED / PROVED.** The paper uses the signed cable loop-soup isomorphism, chaos limits, measurable recovery of the field from positive Gaussian multiplicative chaos and the signed excursion representation. The positive chaos identifies *which* limiting field carries the signs. The projected random-walk soup supplies joint convergence of cluster-restricted unsigned measures. A strict hit in each of two open sets persists for the approximating connected witness and forces the corresponding one-sign path test. No claim of continuity of the reconstruction map is used.

A related check on a proposed partition uses addresses chosen from unsigned data. Assign zero to absent addresses and call their relations false. For each pair the expected sign product equals the probability of a common supplier. Once a separate geometric proof gives inclusion of one relation in the other, convergence of those products gives equality almost surely, pair by pair.

## Limits

Total measure convergence and Hausdorff convergence do not imply convergence of restricted measures. A sign-dependent choice can bias the flip. Shared prelimit signs need no independence for the domination step, but the partition identity requires the appropriate conditional sign decorrelation.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct gap use. A global center flip leaves many local gauge-invariant observables unchanged. If the reconstructed object is invariant too, the contradiction disappears. Centerless groups would require a different transformation.
