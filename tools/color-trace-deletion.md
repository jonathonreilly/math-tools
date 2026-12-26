---
name: Deleting a repeated color by a square-root Laplacian test
does: Control the trace of a square root under a signed change of pair weights without matrix ordering.
use_when: A star is replaced by cross edges and the weight changes can be grouped into triangle differences.
kind: comparison
field: Euclidean network geometry
status: proved
checked: CHECKED by Codex on the polarization sign, maximum principle and noncommutative trace expansion.
source: https://hexagonmath.org/pdf/2612.08162v1 pp. 4–6, Lemmas 3.1 and 4.1, Proposition 3.2
found: 2026-12-26
---

## Statement

PROVED for colored trees. CHECKED general form of the same proof. Let \(K,K'\) be Laplacians on the same \(k\ge2\) labels, with all off-diagonals of \(K\) strictly negative and \(K'\) positive semidefinite annihilating constants. Put \(L_{ab}=(e_a-e_b)(e_a-e_b)^T\). If
\[
 K-K'=\sum_{x,a,b} c_{xab}(L_{xa}+L_{xb}-L_{ab}),\quad c_{xab}\ge0,
\]
then \(\operatorname{tr}\sqrt{K'}\le\operatorname{tr}\sqrt K\). In a finite tree with trivalent nonleaves and all labels used on the leaves, put weight \(2^{1-d(i,j)}\) between the colors of each pair of leaves at combinatorial distance \(d\). Deleting a repeated-color leaf and suppressing the resulting bivalent vertex gives exactly such a change.

## Why it works

Let \(B=\sqrt K,\ R=B^\dagger\). For \(\gamma> \max K_{aa}\), set \(W=I-K/\gamma,\ X_0=0,\ X_{r+1}=(W+X_r^2)/2\). Entrywise monotonicity and row sums at most one give a limit \(X\), with \(\sqrt\gamma(I-X)=B\) by squaring and positivity. Thus \(B\) itself has strictly negative off-diagonals. Now \(h=R(e_x-e_b)\) satisfies \(Bh=e_x-e_b\), so its maximum occurs at \(x\) when \(b\ne x\). Polarization gives \(\operatorname{tr}R(L_{xa}+L_{xb}-L_{ab})=2(h_x-h_a)\ge0\). CHECKED. For \(D=\sqrt{K'}\),
\[
0\le\operatorname{tr}((B-D)R(B-D))=\operatorname{tr}B-2\operatorname{tr}D+\operatorname{tr}(RK')\le2\operatorname{tr}(B-D).
\]
Only cyclicity and \(BR=RB\) equal to projection off constants were used.

At the deleted leaf's neighbor split unit mass down each remaining branch, halving at forks, to obtain probabilities \(\alpha_i,\beta_j\). Lost incident weights are \(\alpha_i/2,\beta_j/2\), and cross weights grow by \(\alpha_i\beta_j/2\). Group by pairs to get the required coefficients.

## Limits

The triangle difference can be indefinite. The sign argument depends on a positive Laplacian, and the comparison gives no strict loss when one branch has only the deleted color. I did not replay the author's Lean formalization.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, a secondary diagnostic if a gauge-invariant boundary response matrix becomes available. Ground the constant mode, then test whether its ungrounded square root has nonpositive off-diagonals and the blocking change lies in the stated cone. For any metric \(d\), a negative value of \(-\sum_{a<b}(K-K')_{ab}d(a,b)\) separates it by the triangle inequality. Even success controls a square-root trace, so a comparison to the transfer trace and a selective nonabelian estimate are still needed.
