---
name: Exact cycle exclusion for local random bijections
does: Price a prescribed internal cycle family with an exact determinant for the absence of further cycles.
use_when: An excursion decomposition leaves independent random matchings of incoming to outgoing arcs.
kind: counting
field: Random permutations
status: proved
checked: Cancellation, factorization and the empty-family case by hand (Codex)
source: https://hexagonmath.org/2612.08069v1 §4, Lemma 5, pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. On the complete directed graph of $n$ vertices including loops, independently choose at each vertex a uniform bijection from incoming to outgoing arcs. This permutes the arcs. In a proper subset of $m$ vertices prescribe any consistent family of disjoint arc cycles. Write $R$ for the internal zero-one adjacency of the arcs used, with matching row and column sums $r_i$, and $D=\mathrm{diag}(n-r_i)$. The probability these are **all** cycles wholly inside is
\[
 (1-m/n)\det(I+D^{-1}R)\prod_i (n)_{r_i}^{-1},
\]
where $(n)_r$ is falling factorial.

## Why it works

CHECKED. Pay the specified matchings. In inclusion–exclusion for leftover cycles fix the union of their arcs. If a vertex has at least two departures in the union, exchange two prescribed outputs there. This involution preserves probability and changes cycle parity. The surviving unions are vertex-disjoint and give $\det(I-D^{-1}(J-R))$, where $J$ is all ones. Since $(I+D^{-1}R)\mathbf1=nD^{-1}\mathbf1$, factor off $I-J/n$. In particular the empty-family probability is $1-m/n$.

## Limits

An occupied arc cannot be prescribed twice. The restriction $m<n$ prevents singular residual degrees. Nonuniform switch weights can destroy the cancellation. I did not audit the total variation estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Test a loop expansion for equal weights under the output transposition at a four-valent site. Distinct intertwiner coefficients would defeat this involution. No direct use established.
