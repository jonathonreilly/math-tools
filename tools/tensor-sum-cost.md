---
name: Spectral cost of summing contractions
does: Bound a sum of tensors by the exponent of the diagonal tensor on the retained indices alone.
use_when: Every summand contracts extra parties and the output parties are identical across all summands.
kind: bound
field: Tensor complexity
status: proved
checked: Codex checked the use of a common type and derived the weighted version by the multinomial theorem.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 34–37, Lemma E.7 and Proposition E.10
found: 2026-12-22
---

## Statement

**PROVED.** Fix a field and a finite set of tensor factors $V$. Let $\varphi$ be nonnegative, normalized on the scalar unit, multiplicative under factorwise tensor products, subadditive under sums, and nonincreasing under local linear maps. Let $\varnothing\ne P\subseteq V$. Assume the diagonal tensor $\sum_{i=1}^m\bigotimes_{p\in P}e_i$ on $P$ has value $m^g$ for $m\ge1$, $0\le g\le1$, with trivial factors elsewhere. Suppose $t=\sum_{j=1}^J f_j(T_j)$ with $J\ge1$, where each $f_j$ is a product of linear functionals on $V\setminus P$ and acts identically on the common spaces at $P$. Then
$\varphi(t)\le J^g\max_j\varphi(T_j)$.

## Why it works

**CHECKED** refinement. In $t^{\otimes n}$ group words by multiplicities $k_j$. In each type, let $M=n!/\prod k_j!$. Start from a product with the $T_j$ in sorted order. Outside $P$, contract the fixed sorted list. Inside $P$ use a shared diagonal index of size $M$ to permute the factors to the chosen word and sum. This is a local linear restriction, costing only $M^g\prod\varphi(T_j)^{k_j}$. For $g>0$ each such term is at most $(\sum_j\varphi(T_j)^{1/g})^{ng}$ by the multinomial expansion. There are at most $(n+1)^J$ types. Take $n$-th roots and let $n$ grow, yielding
$\varphi(t)\le(\sum_j\varphi(T_j)^{1/g})^g$. At $g=0$ take the maximum directly.

## Limits

A fixed finite sum is essential to the subexponential type count. Output-dependent transformations that depend on hidden contracted indices cannot be performed by this shared label. The spectral exponent has to be bounded separately. This argument controls no analytic norm without the stated axioms.

## Tried on

- **Yang–Mills (2026-12-22) — CHECKED, failed for direct amplitude bounds.** Maps can rescale by arbitrary constants while restrictions cost nothing here. A nonzero amplitude norm cannot be monotone under all such maps.
- **Matrix multiplication exponent (2026-12-22) — ARGUED, open.** For tensor decompositions with many unequal terms, first compare the weighted bound with the maximum bound and check whether the relevant exponent is strictly below one.
