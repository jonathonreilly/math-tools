---
name: Proportionality from the cheapest half of two covers
does: Upgrade one-sided tests on retained edges and a global cost ceiling to a summed absolute error for all edges.
use_when: Many local allocations share a budget and almost any half of a double cover retains one full copy.
kind: bound
field: Combinatorics and arithmetic geometry
status: proved
checked: Codex derived explicit constants from the median proof and tested the missing subset hypothesis by hand. The section rank estimates are inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026/build/main.tex#L5094-L5218 (General BSD, §8.2, distribution over incident edges)
found: 2026-12-27
---

## Statement

**PROVED** in asymptotic form. **CHECKED** quantitative version. For finitely many sources \(y\) let \(m_y\ge0\) and attach finitely many edges of weights \(f_e>0\) and costs \(c_e\ge0\). Put \(s_y=\sum_{e\sim y} f_e,\ M_y=\sum_{e\sim y}c_e\), with each edge assigned to one source. Assume
\[
\sum_y(M_y-2m_y)\le E,\qquad
m_y\le\sum_{e\in A}c_e+B_y(1-\sum_{e\in A}f_e)_++d_y
\]
for every outgoing subset \(A\) at \(y\), with \(B_y,d_y,E\ge0\). Set \(u_y=\max_{e\sim y}f_e\) (zero for an empty list) and \(D_y=d_y+B_y((1-s_y/2)_++u_y)\). Then
\[
\sum_y\sum_{e\sim y}|c_e-f_e m_y|
\le 3E+8\sum_yD_y+\sum_y|2-s_y|m_y.
\]
One may omit the \(u_y\) term if the subset hypothesis holds for fractional edges.

## Why it works

**CHECKED.** Sort by \(c_e/f_e\), split at half total weight, prorating one crossing edge. With \(a\) a weighted median (zero for the empty list), upper cost minus lower cost equals \(\Delta_y=\sum |c_e-af_e|\). Drop the fractional edge from the lower half. Nonnegativity and the retention bound give \(M_y-\Delta_y\ge2m_y-2D_y\). Thus \(g_y=M_y-2m_y\ge-2D_y,\ \sum\Delta_y\le E+2\sum D_y,\ \sum|g_y|\le E+4\sum D_y\). Moving the median to \(m_y\) costs at most \(\Delta_y+|M_y-s_y m_y|\) extra. This proves the formula. The same cost order must be retained throughout the split.

## Limits

Two totals alone allow all cost on one of two equal-weight halves, even with arbitrarily fine edges. The subset hypothesis is essential. **PROVED** in §8 the preceding [marginal comparison](marginal-kernel.md) and joint ranks in §5 supply it. **CITED** the latter use Synthetic I. Errors must sum over all sources. A bound per edge generally loses the gain.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open.** Try two offset block covers of a seam. The immediate test is to keep the cheapest half, including adversarially disconnected selections, and measure the kernel on boundary data. Independent boundary coordinates supported in the deleted region already defeat naive duplication. Only redundant observations could qualify.
- **ARGUED · Locally correctable codes, untested.** Check whether near-optimal repair costs must distribute almost uniformly in a redundant family of recovery tests.
