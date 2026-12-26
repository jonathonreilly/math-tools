---
name: Two phase moments force a cubic Hadamard matrix
does: Classify the six-by-six unit-modulus matrices that stay Hadamard on entrywise squaring.
use_when: Both first and second powers of every row ratio sum to zero.
kind: rigidity
field: Complex Hadamard matrices
status: proved
checked: CHECKED by Codex via support intersections, a dimension contradiction and the sign parity of the five-cycle.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026.pdf — §3, cubic classification (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/build/sections/03-cubic.tex#L12-L125)
found: 2026-12-26
---

## Statement

PROVED. Suppose $H$ is a $6\times6$ unit-modulus matrix with $HH^*=6I$ and the same identity for its entrywise square. Up to row and column phases and permutations, its initial row, initial column and diagonal are ones. On the remaining five indices take a five-cycle. Its edges carry $\omega=e^{2\pi i/3}$ in both directions and other off-diagonal positions carry $\omega^{-1}$.

## Why it works

For a ratio $v$ of distinct rows or columns, Newton identities give $e_1=e_2=0$ and $e_{6-j}=e_6\overline{e_j}$ for elementary symmetric functions. The root polynomial is quadratic in $z^3$, so $v$ consists of two rotated triples. Dephase the initial row and column. Each nonconstant cubed row has one value $x\ne1$ on three of the remaining five positions. If two supports differ with intersection size $k=1$ or $2$, their ratio has values $1,x,y^{-1},xy^{-1}$ with counts $k,3-k,3-k,k$. At most two distinct values forces $x=y=-1$, giving unequal counts $2,4$. Thus supports coincide, also for columns.

A nonconstant cube would now differ from one on a single constant $3\times3$ block. Restrict each class of three rows to its columns. Opposite classes are orthogonal there since the ratio triples separate. Each span has dimension at least two. Otherwise the three proportional restrictions force proportional complementary restrictions by equality in Cauchy–Schwarz, impossible for three orthogonal full rows. This would put four dimensions in three.

Every entry is thus cubic. Each noninitial row or column has two occurrences per root. Align the extra ones diagonally. Each pair of noninitial rows agrees in exactly one of the other three noninitial positions. The other two signs mismatch, so their products over those three positions agree. Each row has two pluses and two minuses, forcing symmetry of the omitted signs. The plus graph is 2-regular on five vertices, hence a cycle.

## Limits

CHECKED that different vertices in the displayed cycle give two of each ratio by separating adjacent and distance-two pairs. The support overlap argument depends on the size six. The computational certificate forcing this alternative in §2 is separate.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no use. Orthogonality after entrywise squaring is a strong extra equality without an analogue for general Wilson holonomies.
