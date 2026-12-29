---
name: Learning positive Walsh masses one bit at a time
does: Recover aggregated Fourier mass under any binary linear map using at most one evaluation per occupied prefix per bit.
use_when: The spectrum is nonnegative and the only desired output is a sparse list of bins or an overflow certificate.
kind: counting
field: Boolean Fourier analysis
status: proved
checked: CHECKED (Codex) by deriving the masked evaluations and the row-span invariant. I did not run the large-edge algorithm.
source: https://github.com/chrisblaschke/hypergraph-cut-certificates/blob/aa775ba248b1d006708c1a3d3a6d11d3d4ecfe84/paper/hypergraph-cut-certificates.pdf pp. 8–9, Lemmas 8–9
found: 2026-12-28
---

## Statement

PROVED. Let $f(z)=\sum_{T\subseteq[p]}c_T\prod_{i\in T}z_i$ on the sign cube, $c_T\ge0$. For any binary $\nu\times p$ matrix $S$ and integer $\sigma\ge1$, exact evaluations recover every nonzero mass $\sum_{ST=u}c_T$ or certify more than $\sigma$ occupied bins in at most $1+\nu\sigma$ calls and polynomial arithmetic time. Identify $T$ with its binary indicator.

## Why it works

CHECKED. Start at the all-positive point to get total mass. Suppose the occupied length-$j$ prefixes are $K$ with known masses. Query sign vectors whose exponent bits are row $j+1$ plus a binary combination $v$ of the first $j$ rows. The responses are $\sum_{u\in K}(-1)^{v\cdot u}(m_{u0}-m_{u1})$. To select $|K|$ independent rows start with ones, successively adjoin each current basis vector multiplied coordinatewise by $((-1)^{u_i})_{u\in K}$ and retain a basis including its masks. After $i$ steps this spans all characters of the first $i$ bits restricted to $K$. At $j$ the columns are orthogonal in the full table. Solve for differences and split using known sums. Every positive bin has a positive child.

## Limits

CHECKED. Signed masses can hide both children under a zero prefix. Bin recovery alone does not resolve collisions. PROVED application — for cut value $c$ and $b$ bounding total weight, $b-c$ has nonnegative spectrum because an uncut edge is the sum of its all-plus and all-minus indicators. Pinning outside signs to plus preserves positivity.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED open diagnostic for a small group of independent center twists. First prove positivity of the chosen table’s Fourier coefficients, then look for overflow. Even exact sparse recovery would miss the excitations in the trivial electric sector. U(1) also has an order-two subgroup, so this alone cannot separate it.
