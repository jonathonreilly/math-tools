---
name: Counting the union of leaves by sharing order
does: Bound the work of a pruned tensor-product recursion for an arbitrary sparse set of requested outputs.
use_when: Per-output work exceeds the naive cost but most expensive leaves serve many outputs.
kind: counting
field: Matrix multiplication and fine-grained complexity
status: proved
checked: Codex double-counted the incidences and derived the geometric tail bound.
source: https://arxiv.org/pdf/2610.06783 §§2.4.2–2.4.4, pp. 25–29
found: 2026-12-22
---

## Statement

**PROVED** Let $0<m\le L$ be integers. Outputs are length-$L$ strings with exactly $m$ stars, other entries from $1,\ldots,9$. Leaves are words over $0,\ldots,9$. A leaf serves a string iff all its unstarred entries agree, with any digits permitted at stars. Let $M=\binom Lm9^{L-m}$. For any requested set $U$ the number of distinct needed leaves is at most
$$\sum_{d=0}^m\min\left\{|U|\binom md9^d,\binom L{m-d}9^{L-m+d}\right\}.$$
At $L=19m$, $D=4^m$, the paper bounds this by $D^{-1/18}(\sqrt D\,|U|+2M)$.

## Why it works

**CHECKED** Group by $m-d$ zero digits. Each output can use the first count per string. The global count is the second one, and each global leaf serves $\binom{L-m+d}d$ strings. At $L=19m$ the ratio of successive global counts is $9(m-d+1)/(18m+d)<1/2$. Sum globally above $m/9$, costing at most $2M\,2^{-m/9}$. Below or at that cutoff, for $t=1/72$ bound the per-output sum by $t^{-m/9}(1+9t)^m\le2^{8m/9}$ (raise to power nine and compare $72(9/8)^9<256$). The bound is affine in tile occupancy, so concentrations of requests on very few tiles do not invalidate the sum.

## Limits

This counts leaves, not encodings, indexing or bit complexity. The paper uses a particular ten-product identity, pre-encodes shared tiles and bounds recursive overhead separately. I did not verify its word-RAM simulation or the final improved exponent.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct analytic use. For a finite tensor contraction enumerate dependency masks first. If every requested character needs nearly every field representation, pruning gives no savings.
- Matrix multiplication exponent (2026-12-22) — ARGUED. The full set already needs every private leaf, so this estimate alone cannot lower the dense exponent.
