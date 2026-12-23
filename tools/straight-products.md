---
name: Packing matrix products by squared distance
does: Assemble individually factorizable blocks in common layers by correcting mixed products in descending distance order.
use_when: Separate factor chains inflate intermediate widths and cross terms cannot simply be ignored.
kind: construction
field: Algebraic complexity
status: proved
checked: Codex checked the path identity, bit count and subtraction over general fields by hand
source: Note 000065 [Lemmas 12.1 and 14.3, pp. 19–20, 24](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000065-pke-from-planted-xor/pke-from-planted-xor.pdf)
found: 2026-12-22
---

## Statement

**PROVED** in a binary factorization construction. **CHECKED** in the following purely algebraic form. Let $b\ge1$, $B=2^b$, $h=\lceil\sqrt b\rceil$, $k\ge2$. Over a field, suppose every $d_0\times d_k$ matrix has a factorization into $k$ matrices of sizes $d_{i-1}\times d_i$, with prescribed allowed sets per layer. Then any $B\times B$ array of such blocks can be realized as a product of $k$ block matrices with internal widths at most
$$d_i\,2^{b+h(\lceil\log_2 k\rceil+3)}.$$
Each layer is a sum of placements of allowed factors, one per endpoint pair. Zeros elsewhere are allowed. The choices may depend on previous factorizations.

## Why it works

Write each endpoint $u$ as an integer point in $h$ coordinates by splitting the $b$ bits into chunks of at most $h$. Route $(u,v)$ from $u$ to $v$ through internal positions
$$((k-i)u+iv,\ \|v-u\|^2),\quad 0<i<k.$$
Use these as the block column of factor $i$ and row of $i+1$. The first component needs at most $b+h\lceil\log_2 k\rceil$ bits. The squared distance is below $h2^{2h}\le2^{3h}$.

**CHECKED.** Expand the product at endpoints $u,v$. Every contributing path uses equal-length displacements $w_i$ with sum $k(v-u)$, by telescoping the integer positions (scale both endpoints by $k$). Thus
$$\sum_i\|w_i-(v-u)\|^2=k(\|w_1\|^2-\|v-u\|^2).$$
Equality to zero forces a single displacement, and the position at each step then fixes both endpoints. Every other path uses only strictly longer pairs. Process pairs longest first, factor the target **minus** the already determined mixed contribution, and place its factors. In characteristic two subtraction is addition.

## Limits

This is a width bound. Computing the mixed terms may be costly. Positive factors, fixed block norms or a promise only for the original inputs can fail after subtraction. The source's additional distributional requirements were not checked.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, failed for positive-only packing.** A trial compression of several cut kernels would require factoring a signed residual. Test a zero target block reached by positive mixed paths. A positive factorization cannot subtract that contribution. No general mass-gap use seen.
