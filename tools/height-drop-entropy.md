---
name: Weighted counting by grouped height drops
does: Bound a sum over order ideals by pricing exposed faces with an exponentially small excess over the natural rate.
use_when: A monotone interface admits many choices of height direction and a unique most efficient integer drop.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex by hand, convex gain, group normalization and wall telescoping
source: https://arxiv.org/pdf/2612.40703v1, Thm. 3.1 and Lemmas 3.2–3.4, pp. 10–13
found: 2026-12-26
---

## Statement

PROVED. For Y≥1 there are c,C>0 and 0<η_k≤C exp(−ck) depending only on Y and k (c,C only on Y). Take integers n≥k≥3, m≥1, 1/Y≤y≤Y and nonnegative W_i≤1/k summing to one. For each down-set F in {0,…,m−1}ⁿ with product order let P_i count pairs x∈F, x+e_i in the box outside F. Let A(F) count maximal elements. Then
$$\sum_F y^{A(F)}(1+y)^{-(1+\eta_k)\sum W_iP_i(F)}\le 2^{C k m^{n-2}}.$$

## Why it works

PROVED. Reduce by Hölder to equal weights on k coordinates. Choose one as height h (column cardinality). At base site w let b(w) be the largest forward-neighbor height, zero outside. In a group of D=k−1 successors of u along the remaining selected axes let M be their maximum. Fix the support of h beforehand. Given the next layer and M, site w has weighted choice count at most 1+yj where j=M−b(w).

CHECKED. Put ω=log₂(1+y), γ=½ log₂((1+y)²/(1+2y)). The convex gap g(j)=γ+(ω−γ)j−log₂(1+yj) takes values γ,0,γ at 0,1,2. Thus β=D⁻¹ log₂ Σ_{j≥0}2^{−Dg(j)} is exponentially small. Charge γ+β+(ω−γ)j per active site. AM–GM bounds the product of residual factors by the average of their Dth powers. For each site different M give distinct j, so summing that average costs ≤1. When some b=m, M is forced and those sites are free. M=0 is separated by the fixed support.

PROVED. Apply fractional Hölder (Finner) layer by layer with power 1/D. Drops telescope along each axis because M≤b(u). On a wall sum h−b along another axis, paying at most m per line. Charge missing group incidences geometrically there. Average over the height axis to get η_k from β/ω.

## Limits

The residual exponent is of codimension two. It grows for fixed n>2 and large m. The bound requires positivity and an order ideal. I did not check every support-count constant or the later cube optimization.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Failed as a direct pressure estimate. Even granting a height model in n=4, the allowed log error grows like m², while the target is absolute. A shared cancellation of wall terms would be needed first.
- Falgas-Ravry–Räty–Tomon antichain problem (2026-12-26). ARGUED. In the intermediate alphabet range test whether wall charges can be shared between adjacent boxes. The paper leaves that range open.
