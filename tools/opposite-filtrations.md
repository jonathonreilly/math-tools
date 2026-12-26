---
name: Transferring a relation through oppositely filtered rewrites
does: Transport one homogeneous component of a relation between two presentations without an algebra homomorphism.
use_when: Two sorting algorithms agree on degree-preserving branches and send all their errors in opposite directions.
kind: algebraic
field: Lie algebras and braid relations
status: proved
checked: CHECKED by Codex by factoring the two normal-form calculations through the common branch tree. The full braid and arrangement action tables were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Deligne-Drinfeld-conjecture-September-23-2026/paper.pdf (§3, leading pentagon and ordering tables) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Deligne-Drinfeld-conjecture-September-23-2026/build/sections/03-degeneration.tex#L141-L459
found: 2026-12-26
---

## Statement

**PROVED** Abstract form of the ordering argument. Consider two linear word presentations over the same field, with a common alphabet at count \(r\) and a fixed terminating linear rewrite strategy in each. Assume each rewrite is an equality in its presentation. Source steps never decrease count, target steps never increase it. On count-\(r\) words the children retaining count, with their coefficients and terminal status, coincide. Suppose ordered source words of count \(r\) are independent modulo the span of all higher-count ordered words. If \(P\) has count \(r\) and \(P+E=0\) in the source for an error \(E\) supported above \(r\), then \(P\) in the target belongs to the span of words below \(r\). If target steps preserve length, the conclusion holds at the original fixed length of homogeneous \(P\).

## Why it works

Once a branch leaves the count it cannot return. Project the source expansion onto ordered count-\(r\) words. Each coefficient is zero separately. The target expansion has exactly the same paths that remain at count \(r\). Only its discarded lower terms remain. In the source paper a swap \(bf=fb+[b,f]\) moves a base letter past a fibre letter. The swap reduces inversions and every commutator term removes a base letter. Lexicographic descent works even when a correction lengthens a word.

## Limits

**CHECKED** Independence only within the chosen count is insufficient. With trivial sorting, impose \(a=b\) in the source at counts 1 and 2 respectively, and no relation in the target. The source relation \(a-b=0\) does not send \(a\) to zero. In the paper leading words \(XX,XU_i,U_i\) form a prefix code in each free fibre. The source preserves weight \(2\cdot\text{length}-\text{count}\), while the target preserves length. A lower-count annihilating functional is still needed to get a scalar equality.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), untested for loop identities only. Sort words by the number of traversals of a cut. Test the first backtracking or recoupling relation for return from a discarded count. No analytic size control follows even if it succeeds.
