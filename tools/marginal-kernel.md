---
name: Comparing optimized marginal costs through a kernel
does: Bound the discrepancy of two optimized increments using only kernel losses on the newly activated maps.
use_when: Two large minima are hard to compare absolutely but old and new observations form commuting squares.
kind: comparison
field: Linear algebra and arithmetic geometry
status: proved
checked: Codex verified the dimension exchange and direction of both quotient maps. Arithmetic realizations are unchecked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L4983-L5093 (General BSD, §8.1, comparison of marginals)
found: 2026-12-27
---

## Statement

**PROVED**, finite-dimensional specialization. On each of two finite-dimensional spaces \(D_i\) over one field, let the old output \(A_{i,s}\) and new output \(J_{i,s}\) be linear, indexed by a finite positive measure space, with bounded measurable ranks on every test subspace. Fix \(a\ge0\). For \(B=A\) or \(B=(A,J)\) put
\[
 C_i(B)=\inf_{U\le D_i}\left(a\,\mathrm{codim}_{D_i} U+
      \int\dim B_{i,s}U\,d\mu(s)\right),\qquad
 m_i=C_i(A,J)-C_i(A).
\]
Assume a single linear \(f:D_1\to D_2\) and output maps \(g_s,j_s\) with \(g_sA_{1,s}=A_{2,s}f,\ j_sJ_{1,s}=J_{2,s}f\). If \(\dim\ker j_s\le b_s\) for integrable \(b\), then \(0\le m_1\le m_2+\int b_s\,d\mu\). Adding the same output after more old ones has smaller or equal marginal cost.

## Why it works

**CHECKED.** Use nearly minimizing \(U\) for system 1 before and \(V\) for system 2 after. Swap to \(U'=U\cap f^{-1}V\) after and \(V'=V+fU\) before. The codimension sum is invariant by \(U/U'\simeq V'/V\). At each index, \(A_1U/A_1U'\twoheadrightarrow A_2V'/A_2V\). The extra rank at \(U'\) is \(\dim J_1(U'\cap\ker A_1)\), mapping into \(J_2(V\cap\ker A_2)\) with loss at most \(b_s\). Integrate and let the optimization slack tend to zero. For diminishing returns use identity on domains and project away old outputs.

## Limits

Only the new quotient kernel is charged. A different \(f\) for every level invalidates the single swap. Finite sums with positive weights suffice. The paper uses additive lengths, score levels and a diagram of section quotients. **CITED** the diagram's geometric inputs come from Synthetic I via general BSD §5. The swap itself requires none of that theory.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Compare the cost of one more seam observation after enlarging a box. Check first whether blocking intertwines all level maps with one domain map, and whether the integrated new kernel stays bounded as the mesh shrinks. A transfer trace has no automatic representation as this infimum.
- **ARGUED · Network coding capacity, untested.** A way to compare linear rank relaxations after receiver erasures. Nonlinear codes need another argument.
