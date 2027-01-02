---
name: Complementary triples for a near-null Schur direction
does: Certify failure of the permanent upper bound using a small integer vector and three-by-three permanents.
use_when: A symmetry block has a simple kernel and fourth-order mixing dominates a tiny eighth-order diagonal shift.
kind: counterexample
field: Matrix analysis
status: proved
checked: Codex proved the compression by hand and recomputed the positive excess in the Lean kernel using ten complementary pairs.
source: https://hexagonmath.org/2612.07578v2 §§3 and 4.1, real frame and compounds, and Appendix B on exact checks
found: 2026-12-28
---

## Statement

PROVED — Let $A=G^TG$ with
$$G=\begin{pmatrix}36&36&36&-1&1&0\\1&-1&0&36&36&36\\-3&-3&6&-3&-3&6\end{pmatrix}.$$
For the Schur power $\Pi_{\sigma,\tau}=\prod_{i=1}^6 A_{\sigma(i),\tau(i)}$ one has $\lambda_{\max}(\Pi)>(1+1/25000000)\operatorname{per} A$. Here the permanent sums permutation products without signs. This real rank-three counterexample survives adjoining an identity block.

## Why it works

PROVED — Start from two orthogonal triples. In a symmetry block where the gap has a simple zero, write the perturbed gap as $\left(\begin{smallmatrix} a&r^*\\r&D\end{smallmatrix}\right)$ with $D=36I+O(c^4)$, $r=O(c^4)$ and $a=O(c^8)$. Search in direction $(1,-r/36)$, since the effective leading gap is $a-\|r\|^2/36$. This exposes a violation missed by testing the original null vector alone.

CHECKED — Group permutations by the image of the first three positions. For fixed row permutation with image $I$, summing columns with image $J$ gives
$$M_{IJ}=\operatorname{per} A[I,J]\operatorname{per} A[I^c,J^c].$$
Each group has 36 permutations. Using normalized indicators compresses $\Pi$ to $M$ without any further factor. Use all ten triples containing 1 in lexicographic order with weights
$$(648,-216,-216,-216,-215,-217,-216,216,215,217),$$
and opposite weights on their complements. Complement symmetry reduces the action to $M_{IJ}-M_{I,J^c}$. [Triples.lean](../work/2026-12-25/b34/Triples.lean) recomputes from the six columns
$$\operatorname{per} A=170632390400000514432,\quad
\|x\|^2=1679624,\quad x^T(M-\operatorname{per}(A)I)x=14310030965356311552.$$
The first equality uses the row sum expansion. The kernel checks the arithmetic and strict scaled inequality. The compression identity is by hand.

## Limits

The negative of this gap is tiny after normalization. Keep integers until the final comparison. I did not verify every coefficient in the small-parameter expansion, the order-five positive certificates or the first two compound tests. This check uses a Rayleigh witness in the subset basis, distinct from the paper's five-dimensional main expansion and its auxiliary determinant check.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open falsification test. For a proposed positive block comparison, look for a nearly null invariant channel, include its leading coupling to the complement and test the corrected vector exactly. A negative Rayleigh value kills the comparison. It would say nothing by itself about the Wilson mass gap.
- Bapat–Sunder first-compound question — The same paper distinguishes the first from the third compound. This example supplies no first-compound violation.
