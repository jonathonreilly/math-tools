---
name: Interpolating signs to split a crossing across two cuts
does: Decompose the product of two equality tensors into two signed low-rank sums with substantially different rank budgets.
use_when: One cut must beat the single-wire dimension while another need only beat its square.
kind: algebraic
field: Tensor networks and circuit complexity
status: proved
checked: CHECKED by Codex by Newton interpolation. Lean checked the one-bit identities, interval width and integer counts in work/Crossing.lean.
source: [139 · two crossing wires](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/saving.tex#L1-L37) [139 · multiple crossings](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/crossing.tex#L51-L69)
found: 2026-12-22
---

## Statement

**PROVED.** For each integer $N\ge0$ and $a,a',b,b'$ binary words of length $N$ there are integer functions with absolute value at most $2^{512(N+1)^2}$ such that
$$
2^N [a=b][a'=b']
=\sum_{z=1}^{2^r}f_z(a,a')f'_z(b,b')
+\sum_{z=1}^{2^{r'}}g_z(a,b')g'_z(a',b),
$$
where nonnegative integers $r,r'$ satisfy $10r\le9N+512$ and $256r'\le511N+512$. Brackets denote indicators. Either cut by itself has matrix rank $4^N$. Directions of the cuts and coefficient growth matter.

## Why it works

**PROVED.** For one bit set $\iota=[a=a'][b=b']$, $A=(a-b')(a'-b)$ and $B=2\iota-A$. Then $B-A=2[a=b][a'=b']$. Across the second cut $A$ is rank one and $B$ has a three-term expression, the product $[a\ne b'][a'\ne b]$ plus twice the all-zero and all-one indicators. Across the first cut $A+B$ has rank one and $A$ costs at most four products.

Multiply $B_i-A_i$ across positions. Replace the sign on terms with $A$-set $S$ by a polynomial $P(|S|)$ agreeing with $(-1)^j$ on $j_0=\lfloor3N/16\rfloor$ through $j_1=\lfloor21N/64\rfloor$. Set $D=j_1-j_0+1$. **CHECKED** an explicit interpolant is
$$
P(j)=(-1)^{j_0}\sum_{i<D}(-2)^i\binom{j-j_0}{i}.
$$
Expanding the shifted binomials by Vandermonde gives integer coefficients $c_i$ in the basis $\binom ji$. Counting marked subsets yields the first sum as
$$
\sum_{|I|<D}c_{|I|}\prod_{i\in I}A_i\prod_{i\notin I}(A_i+B_i).
$$
Its length is at most $\sum_{i<D}\binom Ni4^i\le36^N/32^{N-D}$ by weighting the unmarked positions by 32. The residual sign vanishes throughout the interpolation interval. On the second cut its length is at most
$7^N/2^{13N/16}+5^N/2^{21N/64}$ by doubling the weights of unmarked or marked positions respectively. Use $36^{16}\le2^{83}$, $7^{256}\le2^{719}$ and $5^{256}\le2^{595}$, then round up to powers of two. For example $|c_i|\le D2^{j_0+2D}$ by the shifted-binomial formula, well within the stated coefficient allowance after multiplying the one-bit factors.

**CHECKED · a smaller cancellation budget.** The explicit Newton coefficients also give a polynomial norm price in the alphabet size $d=2^N$. Write $U$ for the first tensor after division by $2^N$, $V=T-U$ for the other and $C=D2^{j_0+2D}$. Entrywise $|U|\le C(3/2)^N$ by summing $\binom Ni2^{-i}$. Hence
$$
\frac{d}{\sqrt{\max(2^r,2^{r'})}}\le
\frac{\|U\|_F+\|V\|_F}{d}
\le 1+2d C(3/2)^N.
$$
For the lower bound, $T$ is a permutation matrix on either specified cut. Pair $T$ with $U+V$ and use the trace norm bound $\|U\|_*\le\sqrt{2^r}\|U\|_F$ in the first flattening, and the corresponding second bound for $V$. The left side grows for large $N$ with these rank caps. The library's fermion-crossing tool has a different objective, controlling the larger of two ranks. The present saving is asymmetric.

## Limits

This trades cuts and uses cancellation. It does not reduce the rank of the original flattening. Taking absolute values or enumerating all choices independently in a large network can erase the gain. The source tracks squared wire loads and a separate routing argument in the global proof. I checked the local identity. The global cost estimates remain unverified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as an exact rewrite.** At a doubled seam apply the identity to paired bundles of binary fundamental indices before contracting the two routings. The preceding lower bound already rules out a uniform guarantee from separate relative Frobenius errors on growing bundles. To continue, one would need cancellation after the external tensors are attached. Rank alone cannot bound a log partition ratio. The algebra is group-blind until a representation-specific contraction estimate enters.
- **ARGUED · matrix multiplication exponent.** Try a tensor power in which alternative flattenings can be routed to the same three output groups. A necessary first check is that regrouping and selecting cuts cost less than the saved rank. This is not a tensor-rank bound on matrix multiplication.
