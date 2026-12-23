---
name: Capped spectral comparison with nonlinear correctors
does: Bound an eigenvalue counting function using one linear capture map and separate possibly nonlinear low-energy approximants.
use_when: Different energy terms need incompatible regularizations of the same state.
kind: comparison
field: Spectral theory and mixing times
status: proved
checked: Codex checked the abstract form estimate and injectivity by hand
source: https://arxiv.org/abs/2612.35417 Theorem 7.2 and Remark 7.3, p. 20, Theorem 15.2, p. 38
found: 2026-12-22
---

## Statement

PROVED in a puzzle sector, CHECKED abstract version. Let \(H\ge0\) act on a finite Hilbert space, \(S=1_{[0,\lambda]}(H)\mathcal H\), and \(J:S\to T\) be linear into another finite Hilbert space with \(\|Jf\|^2\ge a\|f\|^2,\ a>0\). On \(T\) take \(A_i\ge0,\ M_i>0\) for finitely many indices. Suppose that for each \(f\in S\) one can find \(g_i\) with
\[
 \sum_i\langle g_i,A_i g_i\rangle\le b\|f\|^2,\qquad
 \sum_i M_i\|Jf-g_i\|^2\le c\|f\|^2
\]
for \(b,c\ge0\). Then, counting multiplicities,
\[
 N_H(\lambda)\le N_{\sum_i\min(A_i,M_i I)}((\sqrt b+\sqrt c)^2/a)
\]
where \(N\) counts through the indicated level. The \(A_i\) need not commute.

## Why it works

CHECKED. Apply the triangle inequality in the direct sum of the ranges of the capped square roots. Use the original energies on \(g_i\) and the caps on the errors. Every vector in the linear space \(JS\) has the resulting Rayleigh bound, and \(\dim JS=\dim S\). Use min–max. In the puzzle the linear map averages out the blank and extends by zero on collisions. The other maps smooth one particle at a time.

## Limits

The estimates must hold on the entire spectral subspace, including superpositions. Counting a capped spectrum can lose all power above a cap. I did not verify the sector-specific estimates supplying \(a,b,c\).

## Tried on

- ARGUED — Yang–Mills (2026-12-22), open. Map low-energy gauge-invariant states to a fixed physical grid by conditional expectation. Test the smallest captured norm on a whole near-degenerate subspace before constructing correctors. CHECKED by hand in the accompanying Wilson test. For a fixed board of straight transports, the entire operator norm on a nonempty excited band can tend to zero, by LANE row 1145 (4) and adjunction. This rejects that board. Try a smoothed board and test the least eigenvalue of the Gram matrix of projected orthonormal low states. A usable comparison also needs a gapped coarse operator and a separate tail estimate.
