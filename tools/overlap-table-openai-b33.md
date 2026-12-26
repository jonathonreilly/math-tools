---
name: Sparse charging of common quotient savings
does: Recover a signed covariance by adding directed threshold savings on one common quotient.
use_when: Several comparisons can exploit the same rank restriction at unequal thresholds.
kind: counting
field: Arithmetic geometry
status: proved
checked: Codex integrated the two areas, expanded the noise terms and checked the lag coefficient. The arithmetic distribution and discarded-pair estimates were not checked.
source: "[Rank discount and lag coefficient](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L809-L924) · [Directed areas and partner selection](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026/build/main.tex#L43812-L43928)"
found: 2026-12-26
---

## Statement

PROVED. Linear conditions over $\mathbb F_p$ with row spaces of dimensions $a,b$ sharing dimension $d$ have joint log index $(a+b-d)\log p$ for their common kernel. In a larger system, disjoint pairs may all take this discount as an upper bound on the cost. The useful extension is to unequal layer depths.

For $u,v\ge0$ put $M(u,v)=\int_0^v\min(z,u)\,dz$. For a pair of slots condition on their frequencies. Suppose $m_i=D_i(1+Y_i/g_i+e_i)\ge0$, $D_i,g_i>0$ fixed, with square-integrable centered signals and errors. Given both signals let the errors have mean zero and zero cross moment. Use the same joint law and the same multiplier for the two directions. Then
$$\frac{g_i g_j}{D_iD_j}\,E[M(m_i,m_j)+M(m_j,m_i)]=g_i g_j+E[Y_iY_j].$$
For a lag $k\ge1$ the source multiplier on this identity is $h^2(\log p)p^{-k/2}$ with mesh $h$. With normalized correlation $p^{-k/2}A_k$ and integrated signed profile weight $-2(L-k\log p)_+/L^2$ the centered correction is $-2(L-k\log p)_+A_k\log p/(L^2p^k)$.

## Why it works

CHECKED. Row-space dimension gives the single discount and subadditivity gives the disjoint-pair bound. The directed area is $(v^2-(v-u)_+^2)/2$. Reflecting the rectangle in the diagonal exchanges the directions, so the areas sum to $uv$. Expand the product before taking expectations. A common random shift inside $Y_i,Y_j$ survives. Independent layer errors disappear. The source divides by the larger frequency in both directions, which is what makes the two multipliers agree.

## Limits

Three identical rows have rank one. Subtracting all three pair discounts gives zero, an invalid upper bound. The paper sparsifies activations, chooses at most one partner per active slot in its directed accounting and pays for discarded options separately. Matching by itself gives no small error. The lag law and the average over starting phases require separate proofs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, worth testing. In a common seam disintegration first retain the entire shared boundary variable and pair the two thresholds before taking absolute values. Check that the two conditionings have the same directional density. If they differ, bound the mismatch times the applicable directed area. A fixed positive error per microscopic seam element already kills this budget. No matching estimate for Wilson weights is established.
