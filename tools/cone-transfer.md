---
name: Transferring column bounds through a positive cone
does: Control an unknown integral basis by a determinant cap and either angular control or a rational map reaching the cone interior.
use_when: Maps between changing positive bases are easier to estimate than their individual coefficients and may lose rank.
kind: bound
field: Modular representation theory
status: proved
checked: Codex derived an explicit determinant comparison using normalized columns and checked both failure examples.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Donovans-Conjecture-over-Algebraic-Closures-of-Prime-Fields-September-24-2026/main.pdf §6 termination and transfer of bounds, condition and cone lemmas
found: 2026-12-28
---

## Statement

**PROVED** in uniform boundedness form. **CHECKED** here with explicit constants. Let \(V_-\) and \(V_+\) be invertible square matrices of sizes \(m,n\) with nonnegative integer entries. Write \(s_j^\pm\) for column sums, and assume \(|\det V_+|\le\Delta\). Either test suffices.

1. If \(m=n\) and an invertible real \(T\) of Euclidean condition number at most \(\kappa\) satisfies \(V_+^{-1}TV_-\ge0\) entrywise, then
\[
 \prod_j s_j^+ \le
 \Delta\, n^{n/2}\kappa^{n-1}\frac{\prod_j s_j^-}{|\det V_-|}.
\]
Every entry of \(V_+\) is bounded by the right side.
2. Let \(A\) have size \(n\times m\) with \(QA\) integral for a positive integer \(Q\). If \(V_+^{-1}AV_-\ge0\) and \(\operatorname{im} A\) contains \(V_+d\) for some \(d>0\) in every coordinate, then
\[
 (V_+)_{ij}\le Q\Delta(AV_-\mathbf1)_i .
\]
No inverse of \(A\) is needed.

## Why it works

The paper compares volumes of cone sections. **CHECKED by another derivation.** Put \(W=TV_-\). Normalize each column of \(W,V_+\) by its coordinate sum. The first normalized matrix is the second times a nonnegative column-stochastic matrix, with absolute determinant at most one by Hadamard. Thus
\[
 \frac{|\det T|\,|\det V_-|}{\prod_j\|W_j\|_1}\le
 \frac{|\det V_+|}{\prod_j s_j^+}.
\]
Use \(\|W_j\|_1\le\sqrt n\|T\|_2s_j^-\) and \(|\det T|\ge\|T\|_2^n/\kappa^{n-1}\). Integrality gives \(s_j^+\ge1\). For the second test every row of \(V_+^{-1}AV_-\) is nonzero by the image condition. Its row sum is at least \(1/(Q\Delta)\) by the adjugate formula. Multiply back by \(V_+\).

In a long product first divide out positive scalar factors. Permutation matrices plus operator errors of size \(\epsilon_i<1/2\) give \(\kappa\le\exp(4\sum_i\epsilon_i)\). The paper uses a [two-edge detour](runner-detour.md) to make these errors summable. It applies the rectangular test at a folding before returning through invertible maps.

## Limits

For \(V_+=\left(\begin{smallmatrix}1&N\\0&1\end{smallmatrix}\right)\), \(V_-=I\), the map \(\operatorname{diag}(1,0)\) misses the interior. Even the positive column \((1,1/(2N))^t\) lies inside but loses denominator control. Both failures allow unbounded \(N\) at determinant one. I did not verify all Lie-theoretic steps supplying the paper's matrices.

## Tried on

- **Yang–Mills (2026-12-28), open for exact multiplicities only.** A fixed finite basis of coarse representation multiplicities could be carried through a rank loss. First compute determinant and dimension growth after one exact fusion. Real Wilson weights have no denominator floor and a growing spin cutoff spoils the first bound. This is no bound on the weighted trace.
