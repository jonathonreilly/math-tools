---
name: Compressing Fibonacci indices at bounded relation cost
does: Reduce infinitely many index patterns to finite ones preserving every short integer relation in both directions.
use_when: All decisions are equality tests on bounded sums of terms from a sparse recurrence.
kind: computation-to-proof
field: Additive combinatorics
status: proved
checked: CHECKED by Codex · checked the split in both directions and the coefficient budget after clearing midpoint denominators
source: https://hexagonmath.org/2612.09614v1 · §4 of the numbered argument, finite index compression, and §5
found: 2026-12-29
---

## Statement

PROVED (extension of Chu's compression, CITED). Let \(F_2=1,F_3=2\) with the Fibonacci recurrence. For any finite increasing index list starting at least at 2, cap its first index at \(P\) and successive gaps at \(G\), then rebuild. For each \((L,P,G)=(8,5,6),(20,7,10),(48,9,14)\), the replacement preserves exactly all zero relations \(\sum c_i F_{n_i}=0,\ c_i\in\mathbb Z,\ \sum|c_i|\le L\). A separate value zero stays fixed.

## Why it works

Write \(\phi=(1+\sqrt5)/2,\ \psi=-1/\phi,\ Q(X)=\sum c_i X^{n_i}\). A relation means the two evaluations coincide, hence are an integer. Starting at \(P\) forces that integer to vanish since \(L\phi^{-P}<1\). Across a gap at least \(G\) after \(n\), a nonzero upper block evaluation has modulus at least \(\phi^{n+G}/L_1\) by its conjugate norm, where \(L_1\) is the upper coefficient cost. The lower block of cost \(L_0\) gives an upper bound \(L_1\phi^{-n-G}+L_0\sqrt5 F_n\). CHECKED. Since \(L_0L_1\le L^2/4\) and \(\sqrt5 F_n/\phi^n\le1+\phi^{-6}\), this would force
\[
 \phi^G\le L^2(\phi^{-4-G}+(1+\phi^{-6})/4).
\]
Each row violates it. [Lean](../work/2026-12-27/b04/Checks.lean) checks strict inequalities after replacing \(\phi\) by the smaller \(809/500\), which weakens both tests. Thus the upper block vanishes at both roots on either side of compression. Its translation is reversible, and the lower relation is unchanged.

## Limits

No order preservation of expressions. Clear all denominators before budgeting. Three signed triples and a midpoint in one four-term test cost at most \(3\cdot6+2=20\). The paper’s separate exhaustive search was not replayed.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No use evident for the Wilson measure. Natural target for larger exceptional sets in the more-sums-than-differences problem, provided one can first anchor the free entries. Open here.
