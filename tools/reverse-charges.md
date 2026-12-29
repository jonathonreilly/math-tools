---
name: Cancelling pair charges between two translate tables
does: Turns two local inequalities on binary rows into a global density bound for a family of translates.
use_when: Rows sampled backwards are symmetric while the forward table has constant diagonal.
kind: local-to-global
field: Additive combinatorics and array design
status: proved
checked: Codex checked the cancellation and counting identity. The five-bit charge inequalities and the proposed layout counts use native_decide in the source and were not replayed.
source: https://doi.org/10.5281/zenodo.25648282 pp. 1–2, proof steps 1–5 and archive Triangle.lean, Charges.lean
found: 2026-12-26
---

## Statement

**PROVED** conditional implication. Let \(G\) be a finite abelian group, \(R\subseteq G\), \(t_1,\ldots,t_m\in G\) and \(W(g)_i=1_R(g-t_i)\). Assume all \(W(g)\) lie in \(\mathcal A\subseteq\{0,1\}^m\). Find real tables \(c_{ij}(x,y)\) for \(i<j\), constants \(a>0,b\) such that for all \(m\)-tuples of allowed rows \(x_i\)
\[
 \sum_{i<j} c_{ij}(x_i,x_j)\le a\sum_i |x_i|-b
 \quad\text{if the matrix is symmetric},
\qquad
 \sum_{i<j} c_{ij}(x_j,x_i)\ge0
 \quad\text{if its diagonal is constant}.
\]
Here \(|x|\) counts ones. Then \(a m^2|R|\ge b|G|\). This is a finite linear feasibility test. Fix \(a=1\) and maximize \(b\) to search for certificates.

## Why it works

**CHECKED.** Use \(x_i=W(g-t_i)\) in the first inequality and \(x_i=W(g+t_i)\) in the second. For pair \(i,j\), substitute \(g-t_i-t_j\) for \(g\) in its second sum. The arguments now coincide in the correct order. After summation each matrix entry contributes \(|R|\) to the mass.

**CITED** instance. In the cyclic group take \(m=5\), two forced endpoints and three optional transmitters. If all three optional pairs work, every row has an endpoint bit or at least two optional bits. For those rows the paper supplies tables with \(a=3\cdot384,\ b=25\cdot384\). This would force \(|G|\le3|R|\), excluding a triangle above that length. To reproduce the search, index variables by unordered index pairs with ordered row arguments. Enumerate symmetric binary matrices by their upper triangle and constant-diagonal matrices by their off-diagonal entries and common bit. Reject any matrix with a forbidden row, then impose the corresponding inequality.

## Limits

The cancellation works for any feasible tables. The particular optimum in the source depends on compiler-backed finite checks, degree estimates from the first uncovered position, and a separate matching construction. No native computation is used as a kernel proof here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** Test a translation-invariant finite alphabet of local gauge-invariant observations. Try separating symmetric and constant-diagonal tables from an undesired density by the finite inequalities. A constant allowed row of too little weight immediately defeats the certificate. Translation identities alone also hold for U(1), so a Wilson-specific restriction on admissible rows or on their probabilities is indispensable.
