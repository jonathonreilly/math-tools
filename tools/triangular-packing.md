---
name: Triangular low-rank packing by induced matchings
does: Packs a square array of rank-bounded blocks into a low-rank matrix with contamination only from strictly higher levels.
use_when: Blocks can absorb already accounted for terms, or the argument recovers data in descending order.
kind: algebraic
field: Matrix theory and additive combinatorics
status: proved
checked: CHECKED by Codex via class counting and rank factorization. Lean checked the coordinate identity in LocalChecks.spill.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000044-decoding-hardness-from-a-cipher/tex/rates.tex#L56-L63 (packing lemma), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000053-pke-from-lpn-beyond-alekhnovich/tex/rewriting.tex#L15-L30 (Ordering the blocks), https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000053-pke-from-lpn-beyond-alekhnovich/tex/packing.tex#L42-L50 (worked example).
found: 2026-12-22
---

## Statement

**PROVED** in notes 44 and 53. Let $X=\prod_{i=1}^d\{0,\ldots,m_i-1\}$ with $d,m_i\ge1$. At every $(u,v)\in X^2$ put an $a\times b$ matrix $E_{uv}$ of rank at most $w$ over a common field. Fix a factorization convention $E_{uv}=L_{uv}R_{uv}$ of inner dimension $w$, zero-padding if necessary. Use the **integer** level $D(u,v)=\sum_i(u_i-v_i)^2$.

There is a matrix $P$ of the same block shape such that
\[
 P_{uv}=E_{uv}+F_{uv}\big((E_{st})_{D(s,t)>D(u,v)}\big),
\quad
 \operatorname{rank}P\le w\left(1+\sum_i(m_i-1)^2\right)\prod_i(2m_i-1).
\]
Here each $F$ is explicit below. For $N=2^k$ rows and columns of blocks, $k\ge1$, divide each index into at most $\lceil\sqrt k\rceil$ chunks of at most $\lceil\sqrt k\rceil$ bits. This gives rank $\le w\,2^{k+O(\sqrt k)}$ at $2^{O(\sqrt k)}$ levels.

## Why it works

**CHECKED.** Give each pair the class $(u+v,D(u,v))$. The sum alone makes any class a matching. Within each class stack the $L$ factors by block row and concatenate the $R$ factors by block column, using zeroes for missing rows and columns. Sum the products over classes. Each product costs rank at most $w$. Counting possible sums and levels gives the displayed bound.

The cross term in cell $(u,v)$ from $(u,v')$ and $(u',v)$ of the same class has
\[
 x=u-v',\quad y=u'-v,\quad x+y=2(u-v),\quad
 D(u,v)=\|x\|^2-\tfrac14\|x-y\|^2 .
\]
If $x=y$ the two original cells coincide. Otherwise the level decreases strictly. Summing precisely these off-diagonal products defines $F_{uv}$. Descending in level recovers all original blocks by subtraction. This identity uses no division in the matrix field.

**CHECKED** small instance. For $X=\{0,1\}^2$ the sum vector has nine possibilities and fixes the distance, so only nine products suffice for sixteen cells. From opposite directed corners, $(00,11)$ and $(11,00)$, the spill lands on the diagonal, two levels lower.

## Limits

**CHECKED.** This is a triangular change of data. The original matrix may have much higher rank. There is no norm or positivity guarantee on the spill. Interpreting the packed matrix as an approximation without bounding all discarded terms is invalid. The rank count relies on the product box structure.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED, failed as direct compression.** Start with the $2\times2$ all-ones matrix $J$ on $X=\{0,1\}$. With unit factors the two diagonal classes give $I$ and the off-diagonal class gives $J$. Both $J$ and $P=I+J$ are positive semidefinite. Yet $\operatorname{tr}(K^2)/\operatorname{tr}(K)^2$ goes from $1$ to $10/16$. This rules out substituting the packed matrix in the pressure test without a separate error identity.
- **Valiant's matrix rigidity problem (2026-12-22) · ARGUED, untested.** An upper bound for a structured family would require controlling the number of changed entries. The first test is whether the lower-level spill can be dense. No sparse perturbation estimate follows from the class count.
