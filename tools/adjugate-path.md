---
name: Detecting four-row support by alternating adjugates
does: Evaluate a two-layer tensor on every consecutive column pattern with one explicit matrix basis.
use_when: Alternating pairs form an odd path and cancellations or a fixed endpoint could erase a projected component.
kind: algebraic
field: Symmetric-group representations
status: proved
checked: Codex rederived the signs, found a single basis for all lists and kernel-checked the segment and closure tables.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Cyclic-Polytabloid-Proof-of-Saxls-Conjecture-September-24-2026/paper.pdf §5 path contraction and segment alternation and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-Tensor-Squares-for-Symmetric-Groups-September-24-2026/main.pdf §4 odd-path support
found: 2026-12-28
---

## Statement

**PROVED.** On \(k=2t+1\) places, \(t\ge0\), take two layers of \(\mathbb C^2\). Put \(e_1\otimes e_2-e_2\otimes e_1\) on pairs \((2,3),(4,5),\ldots\) in layer one and \((1,2),(3,4),\ldots\) in layer two. Put \(e_1\) at both remaining endpoints. The cyclic span under simultaneous position permutations contains every complex Specht type of size \(k\) with at most four rows. More precisely for any ordered decomposition into consecutive segments of lengths \(r_j\in\{1,2,3,4\}\), one can test this generator nontrivially by alternating the first \(r_j\) covectors of a common ordered basis independently on each segment.

**CHECKED — one explicit basis for all lengths.** Identify pair covectors with matrices by evaluation on the two letters. Take the simultaneous conjugates by \(Q=\left(\begin{smallmatrix}1&1\\1&2\end{smallmatrix}\right)\) of
\[
 I,\quad Z=\operatorname{diag}(1,-1),\quad X=\begin{pmatrix}0&1\\1&0\end{pmatrix},
 \quad J=ZX .
\]
For unnormalized sums the absolute contraction is at least \(\prod_j r_j!\).

## Why it works

Contract the pairs in path order. The resulting scalar is
\((-1)^t[M_1\operatorname{adj}(M_2)M_3\cdots M_k]_{11}\)
because \(JM^tJ=-\operatorname{adj}M\). Adjugation is linear here. The three traceless basis matrices anticommute and adjugation negates them. Moving the identity across one slot changes both the permutation sign and the parity of its adjugation, so every signed summand agrees. For lengths 1 through 4 the segment products starting on odd positions are \(I,-2Z,-6J,-24I\), respectively. For even starts they are \(I,2Z,-6J,24I\).

**CHECKED.** After removing factorials the products stay in \(\{\pm I,\pm Z,\pm X,\pm J\}\). The four conjugated upper left entries are \(1,3,1,-3\). Adjugation commutes with conjugation. Thus every product works with the displayed \(Q\), including the length list \(3,2\) that loses its corner in the original basis. [Path.lean](../work/Path.lean) verifies the eight alternating sums by recursive signed deletion, all products up to sign and nonvanishing of the four corners ([kernel output](../work/path01.log)). **CITED** polytabloid theory identifies the orbit of the dual test with the Specht module whose column lengths are the segment sizes. Nonzero pairing gives the corresponding quotient.

## Limits

The lower bound uses a nonorthonormal basis and unnormalized tensors. It is not a spectral bound. Consecutive positions and alternating adjugation are essential to this proof. The Lean checks cover matrix arithmetic, not representation theory.

## Tried on

- **Yang–Mills (2026-12-28), worked for two specific conditional Wilson words.** [Four-link test](../work/recoupling.md) computes the normalized cost of crossing two SU(2) pairings. A bare change of coupling order has norm one. Separate long runs supply a discount even with the exterior fixed. [Interleaved triple](interleaved-triple.md) tests every spin. Reject a proposed slab use if either run is short or if the boundary data consume the saving.
- **Symmetric and exterior refinements of Saxl's conjecture (2026-12-28), open.** Project the generator onto layer-exchange parity. Check whether the two endpoint evaluations cancel before trying to retain a prescribed parity.
