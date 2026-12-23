---
name: Exact extraction on a fixed-weight tensor slice
does: Eliminate all error monomials of a degeneration at parameter one by choosing the same total weight on three legs.
use_when: An unwanted local term can only increase the total input weight relative to the output.
kind: algebraic
field: Algebraic complexity
status: proved
checked: Codex expanded the local identity and checked the equality condition after taking tensor powers.
source: https://arxiv.org/html/2610.06783v1 §§2.2–2.3, Lemmas 6, 8 and 9
found: 2026-12-22
---

## Statement

**CHECKED** general form of the **PROVED** slice argument. For a finite trilinear array $A=G+E$ over a commutative ring assign integer weights $a_i,b_j,c_k$ to the three alphabets. Assume each nonzero coefficient of $G$ has $a_i+b_j-2c_k=0$ and every one of $E$ has this number strictly positive. Restrict $A^{\otimes L}$ to index strings of respective total weights $m_1,m_2,m_3$ with $m_1+m_2=2m_3$. This is exactly the corresponding restriction of $G^{\otimes L}$.

In the paper $G$ is a direct sum of a length-four dot product and a $3\times3$ outer product. Give dot symbols weight 1, all others 0, and use $m_1=m_2=m_3=m\le L$. The slice contains $\binom Lm$ independent matrix products of shape $3^{L-m}\times4^m$ by $4^m\times3^{L-m}$, realizable with $10^L$ scalar multiplications.

## Why it works

Total defect adds. One error factor already makes equality impossible. In a surviving term the dot positions coincide on all three legs, so each choice of positions is an independent block.

To implement it, pad two $2\times2$ arrays $p,q$ to $3\times3$ by adding a row to give $p$ zero column sums and a zero column, and a column to give $q$ zero row sums and a zero row. Form nine products $(x_i+p_{ij})(y_j+q_{ij})$ and one $-(\sum x_i)(\sum y_j)$. Their sum is the dot product since the mixed terms cancel and the padding has disjoint added supports. Each of the first nine products separately equals the outer entry plus terms with positive defect. Tensor, set off-slice inputs to zero and retain only on-slice outputs. No limiting arithmetic is needed.

## Limits

Signed cancellation must be available in the base ring. Errors of both signs can compensate across coordinates. The multiplication count omits encoding and decoding costs.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED, failed for a naive spin grading.** For the fundamental SU(2) representation, the tensor square contains both the singlet and spin one (antisymmetric and symmetric tensors). Thus a rule counting only upward changes in intermediate spin misses return paths. A different nonnegative additive defect would be needed.
- **Matrix multiplication exponent (2026-12-22) — ARGUED, open.** Look for a larger exact surviving direct sum. Check feasibility of the linear weight constraints before estimating asymptotic rank.
