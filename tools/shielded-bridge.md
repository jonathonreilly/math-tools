---
name: Shielding the first successful bridge
does: Replaces a perforated separator by an exact conditional cut without multiplying its shielding error by the number of trials.
use_when: Rare compatible crossing attempts can be repeated but the successful trial biases its neighborhood.
kind: multiscale
field: Planar probability
status: proved
checked: CHECKED by Codex by summing first-success probabilities and deriving the truncation inequality. The model-specific crossing constants were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-joint-scaling-limit-of-critical-Ashkin-Teller-currents-October-6-2026/main.pdf §§3 and 5, selected arms, bridge coupling and exterior orthogonality
found: 2026-12-22
---

## Statement

**PROVED.** For a gap with \(M\) sequential trials, write \(\mathcal H_j\) for its past, \(A_j\) for two arms reaching a prescribed hole, and \(G_j\) for an enclosing shield. Failure of all earlier trials is past-measurable. Assume conditionally on the past that \(P(A_j)\ge p>0,\ P(G_j^c)\le\eta\) and the two success indicators are positively correlated. For the first successful index \(J\) (infinity on failure),
\[
 P(J=\infty)\le(1-p)^M,\qquad P(J<\infty,G_J^c)\le\eta.
\]

Consider \(g\) gaps. Keep the original pattern law, and on success in every gap insert deterministic bridges selected from the pattern, one at a time. Suppose each adjacent conditional coupling agrees on an insertion \(X\), exterior data \(E\), and retained data \(Y\) whenever the gap is shielded in the lower law. Require shielding probabilities given the pattern to be nondecreasing under previous insertions, and use identical coupling on failure. In the final law require \(X\) and \(E\) conditionally independent given \(Y\) on the \(Y\)-measurable success event. Then in the original law, for \(X_T\) clipped to \([-T,T]\),
\[
 \|E[X_T\mid E]\|_1\le
 \|E[X_T\mid Y]\|_1+4Tg\eta+2Tg(1-p)^M .
\]
For integrable \(X\), using \(X\) on both sides adds \(2E|X-X_T|\) to the error.

## Why it works

**CHECKED.** The joint probability of the arms and shield failure at step \(j\) is at most \(\eta P(A_j\mid\mathcal H_j)\) conditionally. Multiply by the indicator of first reaching \(j\), then sum the disjoint first successes. This is an averaged bound. After gluing adjacent couplings their mismatch probability is at most \(g\eta\). Test against all exterior functions bounded by one. Switching laws costs \(2T\) per unit mismatch, first for the exterior and again for \(Y\). Conditional independence gives the middle comparison.

**PROVED application.** With \(g=4\), an exact complementary open edge has weight \(t1_{\{s_i=s_j\}}\), independent of transverse spins, after the other current decoration has been summed out. Add bridges in shielded disks. On the remaining separator core fix both incident transverse colors wherever the edge still couples them. This factors the unsummed spin density. First make the clipping error small, then reduce the hole ratio so \(\eta\) is small, then increase \(M\) for that ratio, then take the mesh limit.

## Limits

Positive association is needed before revealing the complete pattern. The averaged shield bound is not a guarantee for each pattern. Summing cluster colors too early can hide a remaining connection across the separator.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, untested.** For a proposed collar exploration measure the ratio of joint success and shield failure to arm success *conditional on previous trials*. If it grows as success becomes rare, repetition cannot save the argument. No corresponding monotone shield for nonabelian links is established.
