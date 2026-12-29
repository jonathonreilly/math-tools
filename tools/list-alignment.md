---
name: Aligning separated lists on a common random subsequence
does: Choose a law before seeing bounded lists so that nearly always each repeated label has a common allowed position.
use_when: Occurrences have overlapping interval hulls but their index sets need not intersect.
kind: local-to-global
field: Extremal combinatorics and graph coloring
status: proved
checked: CHECKED by Codex with a separate finite proof. Lean kernel checked the bracketing and comparison identities only in work/Interleave.lean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hardness-of-finding-large-independent-sets-in-three-colorable-graphs-September-24-2026/Hardness-of-finding-large-independent-sets-in-three-colorable-graphs-September-24-2026.pdf §5 and §8, distributional alignment. Finite route uses https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-directed-feedback-vertex-set-September-23-2026/paper.pdf §4, rank spreading.
found: 2026-12-26
---

## Statement

PROVED · For integers \(s,d\ge1\) and \(\eta>0\) there exist \(r\ge s\) and a rational law on \(s\)-subsets \(B\subset[r]\), fixed before the following input. For any universe \(M\) and lists \(A_I\subset M,\ |A_I|\le d\) for nonempty \(I\subset[r],\ |I|\le s\), suppose \(A_I\cap A_J=\varnothing\) whenever \(\max I<\min J\). With probability at least \(1-\eta\) there is a map \(a:M\to B\) with \(a(A_I)\subseteq I\) for **all** nonempty \(I\subseteq B\). The map may use the sampled set and lists.

## Why it works

PROVED · The paper reduces labels to finite equality patterns. Minimax turns universal failure into random patterns bad on each fixed set. Ramsey homogenization and compactness give an order-invariant array on the rationals. For a label take the supremum of the first positions of its occurrences. Separation keeps this cut in every occurrence's interval hull. Invariance under order maps fixing a slot's index set gives zero probability to each open gap between those indices, by moving one rational endpoint of a test interval. Countability then gives a common index for every label.

CHECKED · A finite derivation using [rank spreading](rank-spreading.md) avoids that limit. Use positions \(0,\ldots,2s\) of a random increasing sample \(z\) from \([r]\), with equal-arity marginal TV at most \(\delta=\eta/(s d\,2^s)\) for arities through \(s+1\). Keep \(b_k=z_{2k+1}\) for \(0\le k<s\). Fix the lists and order their slots before sampling. For each appearing label \(x\) use the **global** cut
\[
 P_x=\max\{\min J:x\in A_J\}.
\]
Every occurrence \(J\) brackets \(P_x\) by separation. A label seen on the retained set therefore has a unique bin \(z_{2k}\le P_x<z_{2k+2}\). Assign it to \(b_k\), and unseen labels arbitrarily.

Fix a nonempty subset \(U\) of retained ranks, one slot of \(A_{\{b_j:j\in U\}}\), and \(k\notin U\). Compare the indicator that this slot exists and its label's cut is at least a test position, first \(z_{2k}\), then \(z_{2k+2}\). Both tests use a tuple of arity \(|U|+1\) with the **same insertion rank** because \(k\notin U\). The cut is computable from the identified label and fixed ambient lists. Their indicator difference is exactly a wrong assignment to \(k\) for this slot. Its expectation is at most \(\delta\). Union bounding fewer than \(s d\,2^s\) choices proves the claim.

## Limits

The law need not be uniform. Lists on the three pairs of a triple can share a label without a common position. Separation alone on that triple is insufficient. The finite construction still uses CITED Ramsey and minimax. Only the bin, insertion order and indicator identities were kernel checked, not the probabilistic argument or the graph reduction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A sequence of scale witnesses would require bounded lists and exclusion of repeated labels on separated intervals. A single persistent neutral label at two isolated scales already violates the input. The sampling law also does not preserve dyadic spacing.
