---
name: Recovering all Boolean moments from an internal rank plateau
does: Decompose a low-rank truncated moment matrix into few selector blocks even beyond the flat levels.
use_when: Only one group of Boolean variables has high available degree and positivity is unavailable.
kind: algebraic
field: Finite-field combinatorics
status: proved
checked: Codex checked the rank plateau, simultaneous idempotents and the complementary-subset minor.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-Hadwigers-conjecture-September-23-2026/paper.pdf §5, label support, 04-moments.tex | https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-the-Colin-de-Verdiere-chromatic-conjecture-September-23-2026/paper.pdf §6, 04-moments.tex, label support
found: 2026-12-26
---

## Statement

PROVED for the construction. CHECKED sufficient general form. Over $\mathbb F_2$ let $s,z$ be bit vectors of arbitrary fixed lengths, $p_s$ the vector of squarefree monomials of degree at most $J$ evaluated at $s$, and $v=p_s\otimes(1,z)$. Suppose $W$ is a linear combination of $vv^T$ over all points and $\operatorname{rank}W\le R$, $J\ge6R+4$. Then
$$W=\sum_{s\in L}(p_s\otimes I)Z_s(p_s\otimes I)^T,\quad |L|\le R,\quad \sum_s\operatorname{rank}Z_s\le R.$$
Each $Z_s$ is symmetric with $(Z_s)_{ii}=(Z_s)_{0i}$ (constant coordinate 0).

## Why it works

PROVED. Write the form as $\Lambda(fg)$ on selector polynomials times affine base coordinates. The ranks at selector degrees $j,j+1,j+2$ coincide for some $j\ge4R+2$, by counting increments. Mod out the radical at $j+2$. Degree $j$ already spans. Multiplication by each selector bit on these representatives descends since it can move to the other argument. Two spare levels justify products. The maps are commuting self-adjoint idempotents, so their joint eigenspaces split orthogonally. Pair projected base coordinates on each to get $Z_s$. A product of at most $|L|-1$ separating affine bits isolates one selector and gives the diagonal rule by Boolean squaring. This determines moments through degree $2j$.

## Limits

CHECKED. If a discrepancy remains choose its least selector degree $d>2j$, fixing a base row and column. For its support $U$ take rows indexed by $A\subset U$ of size $\lfloor d/2\rfloor$ and columns by $U\setminus A'$ on the same index set. Their union is all of $U$ exactly on the diagonal. This gives an identity minor larger than $2R$, impossible for the difference. Both degrees fit since $d\le2J$. This step replaces an assumption of flatness at the final levels. The argument uses squarefree reduction and the given moment span, not just symmetry of $W$.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Even a center reduction would need a uniform binary rank bound. Test independent local plaquette signs first, since independent coordinates readily generate rank growing with volume.
