---
name: Contracting noncommuting moment words with open indices
does: Control the operator norm of an expected even matrix power without paying for the carrier dimension.
use_when: Independent scalar randomness multiplies fixed matrices, and equality patterns cross in the product.
kind: bound
field: Matrix probability
status: proved
checked: Checked the ordered contractions, cumulant count and distinction from the expected norm (Codex, by hand)
source: OpenAI 238 [§8, transversal splitting lemma, imbalance moment](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED for independent fair signs. CHECKED cumulant version. Let $W_i$ be finitely many fixed self-adjoint matrices on one finite-dimensional space, $K=\max_i\|W_i\|$, $M^2=\|\sum_i W_i^2\|$. Let independent centered real $\xi_i$ have moments through order $2l$, $l\ge1$, with cumulants $|\kappa_b(\xi_i)|\le b!R^b$ for $2\le b\le2l$. Then for an absolute constant $C$,

$$
 \left\|\mathbb E\left(\sum_i\xi_i W_i\right)^{2l}\right\|
 \le [C R(M\sqrt l+Kl)]^{2l}.
$$

The coefficients of $\log\cosh t$ give the required bound with an absolute $R$ for signs.

## Why it works

CHECKED. Expand scalar moments by partitions of positions, using the formal logarithm of the moment generating series through the required order. Each block forces one repeated index. Distinct blocks can reuse indices, a crucial advantage over grouping by exact coincidences. For each block of size $b$ normalize its cumulant by $b!R^b$, putting that bounded diagonal multiplier on the corresponding index space. The case $R=0$ is trivial.

Read the operator word from the right. On opening a block use $x\mapsto\sum_i W_i x\otimes e_i$ of norm $M$. Keep that index in its own tensor factor. At intermediate occurrences use the block diagonal map with entries $W_i$ of norm at most $K$. Close using the first map's adjoint. Permuting open indices costs one, even for crossing partitions. With $h$ blocks this costs $M^{2h}K^{2l-2h}$. For ordered sizes $b_j\ge2$ summing to $2l$, count partitions with weight $(2l)!/(h!\prod b_j!)$ and sum over size lists. The factorials cancel. Use $(2l)!/h!\le(2l)^{2l-h}$ and at most $2^{2l}$ lists.

## Limits

CHECKED. The operator norm is outside the expectation. For $m$ signed diagonal matrices indexed by all $2^m$ sign strings, take $W_i$ to read bit $i$ as a sign on the diagonal. The expected square is $mI$, whereas every realization of the sum has squared norm $m^2$. I did not verify every subsequent induction constant.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Average a centered operator expansion over independent auxiliary boundary signs or conditionally independent separated links. Test the second moment on the physical subspace. If only an expected maximum controls the next step, the diagonal counterexample kills this inference. Check the trace multiplicity separately.
