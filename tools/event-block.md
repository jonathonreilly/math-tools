---
name: Integer certificate for a block of discrepancy jumps
does: Certify the sign at every event of a staircase against a smooth trend with one running maximum and two enclosures per block.
use_when: The expensive part of a first-crossing computation is evaluating the continuous main term at each jump.
kind: computation-to-proof
field: Computational number theory
status: proved
checked: CHECKED by Codex by the affine minorant and independent block concatenation below.
source: https://doi.org/10.5281/zenodo.25645790 §§1–2, pp. 2–3. See §5 for the separate native checks.
found: 2026-12-28
---

## Statement

**PROVED.** Take a strictly increasing list of integer event times. Let \(N\) count those strictly before \(a\), with \(p_1<\dots<p_k\) in \([a,b)\). Let \(H\) be increasing, differentiable and concave on \([a,b]\). For positive integer \(Q\), take integers \(L\le QH(a)\), \(M\le QH'(b)\). For nonempty blocks compute
\[
E=\max_{1\le j\le k}\{Qj-M(p_j-a)\}.
\]
If \(QN+E<L\), then the inclusive count minus \(H\) is negative at every jump in the block. Empty blocks have no jump to test. Between jumps the discrepancy cannot increase. Check the left edge of the entire search separately and certify a proposed positive event with an upper bound on \(H\).

## Why it works

**CHECKED.** Integrating \(H'\ge M/Q\) from the left gives \(QH(p_j)\ge L+M(p_j-a)\). Rearrangement gives the test. A useful parallel implementation stores \((k,E)\) for segments with the same anchor and slope. Merge by \((k,E)\star(l,F)=(k+l,\max(E,Qk+F))\), with empty maximum \(-\infty\). Both bracketings give the maximum of the three prefix-shifted terms. This lets a sieve discard event times after processing.

## Limits

Use the right endpoint for the slope. A left tangent is an upper bound. A nonnegative certificate is inconclusive, so subdivide or evaluate individually. Completeness of the event stream, sufficient integer width and the analytic enclosures are distinct obligations. The source's specific gap-six crossing uses 339 native evaluations, not replayed here.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No staircase representation or concavity for the difference of box pressures is known here. No direct use.
- Prime number races (2026-12-28), ARGUED. For first-excess searches against a monotone prediction, split near close calls. A finite certificate cannot prove infinitely many changes of sign.
