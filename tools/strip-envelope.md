---
name: An order-optimized upper bound for signed strip sums
does: Bound a Schur coefficient on an entire box of partition gaps by minimizing over cycle removal orders.
use_when: A signed recurrence has a prescribed remaining size and expensive intermediate partitions.
kind: bound
field: Symmetric functions
status: proved
checked: Codex checked the residue matching and derived the width bound including the fixed-sum saving.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Foulkes-Conjecture-for-the-Sixth-Symmetric-Power-September-25-2026/main.pdf §3 signed strips and monotone upper certificate
found: 2026-12-28
---

## Statement

**PROVED** for \(m=6\) in §3. **CHECKED** by the same proof for integers \(m,b\ge1\). Pad a partition \(\lambda\vdash mb\) of length at most \(m\) by zeros. For \(2\le s<m\) define
\[
 w_{sj}=1+\lambda_j-\lambda_{j+m-s}\quad(1\le j\le s),\qquad
 N_s=\prod_{j=1}^s w_{sj}/\max_j w_{sj},\qquad N_0=N_1=1 .
\]
For each permutation \(\pi\in S_m\), order its cycle lengths as \(i_1,\dots,i_v\). Then
\[
 [s_\lambda] h_m[h_b]\le
 \left\lfloor\frac1{m!}\sum_{\pi\in S_m}
 \min_{\text{orders}}\prod_{t=1}^v N_{m-i_1-\cdots-i_t}\right\rfloor .
\]
Here \(s_\lambda\) is a Schur function and \(h\) denotes complete symmetric functions composed by plethysm. The right side is nondecreasing in every adjacent part difference. It can be evaluated at upper gaps even if their partition size is not divisible by \(m\).

## Why it works

Average \(\prod_c h_b(X^{|c|})\) over cycles of permutations. For one removal from \(\gamma\) to \(\mu\) of size \(ib\), let \(l_j=\gamma_j+m-j,\ a_k=\mu_k+m-k\). The Schur alternant gives the determinant of the zero-one matrix testing \(a_k\le l_j\) and equality modulo \(i\). Group by residue. Each block has nested terminal row supports, so a nonzero determinant requires a unique matching of sign \(\pm1\). Matched values are bounded above by \(l_j\) and strictly exceed the next \(l\) of that residue. Among the first \(j+i\) positions, at least \(j\) have a predecessor of the same residue. Those predecessor values are at least \(l_{j+i}+i\). Sorting and subtracting the staircase yields \(\gamma_j\ge\mu_j\ge\gamma_{j+i}\) where defined.

With \(s\) factors left, the trace character is supported in length at most \(s\) by Pieri on the underlying tensor power. Iteration bounds each coordinate by the indicated interval. The sum \(sb\) determines one coordinate, so omit the widest. Minimize independently for each cycle type. Each \(N_s\) is a minimum of monotone products.

## Limits

**CHECKED.** Prune zero coefficients of the remaining product at each stage before taking absolute values. Individual unpruned signed paths can pass through longer shapes. The estimate loses both signs and compatibility across stages. No finite search was replayed.

## Tried on

- **Foulkes conjecture (2026-12-28), open in general.** Pair upper box corners with transported lower bounds from [multiplicity powers](multiplicity-powers.md). Test a near-rectangular family for excess widths first.
- **Yang–Mills (2026-12-28), failed as a direct bound.** Discarding recoupling signs can enlarge the absolute sum at every slice. Test a channel with two opposite contributions before using this for a pressure difference.
