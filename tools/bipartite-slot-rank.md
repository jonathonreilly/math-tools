---
name: Edge counts from a balanced weighted incidence matrix
does: Bound the number of slots in a bipartite multigraph from an upper bound on its multiplicity rank.
use_when: Paths telescope in one direction and a repeated block size vanishes in a suitable characteristic.
kind: counting
field: Design theory
status: proved
checked: CHECKED by Codex by the rank inequality for a product of rectangular matrices
source: https://doi.org/10.5281/zenodo.25657657 §4.2 Lemma 4.1 pp. 13–14 equations (4.2)–(4.4)
found: 2026-12-26
---

## Statement

**PROVED.** Let a finite connected bipartite multigraph have parts of sizes \(r,s\), \(l\) individual edges, and multiplicity matrix \(M\) over any field. Suppose nonzero row multipliers \(w_i\) make every row and column sum of \(\mathrm{diag}(w)M\) zero. Then
\[
 l\ge2(r+s-1-\mathrm{rank}\,M).
\]
In particular if each row has \(d\) slots, the characteristic divides \(d\), and \(AM=0\) for a rank-\(\rho\) matrix \(A\) whose row space contains an everywhere nonzero vector, then \(dr\ge2(\rho+s-1)\).

## Why it works

**CHECKED.** Orient every edge left to right. Let \(B\) be vertex-edge incidence and \(D\) diagonal with the left endpoint multiplier on each edge. The diagonal blocks of \(BDB^T\) vanish by the two balancing conditions, so its rank is twice that of \(M\). Connectivity gives \(\mathrm{rank}\,B=r+s-1\) by propagation of equal endpoint values. The rank inequality for the product of \(BD\) and \(B^T\) gives the claimed bound. For the corollary use \(\mathrm{rank}\,M\le r-\rho\).

In the paper identify marked symbols and let the columns of \(A\) be endpoint differences. Trail sums telescope, and distinct heights on the symbols give the needed row vector over a sufficiently large extension field.

## Limits

Count individual slots even if their multiplicity vanishes in the field. A zero height difference invalidates invertibility. The small block cases, residual discharging, construction and reported Lean formalization were not independently checked.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Try parity incidence of half-integral representation surfaces, first verifying both balance conditions. Reject as a gap proof if it sees only mod-two defects, since integer-spin excitations survive that test.
- Sharp random-design thresholds (2026-12-26) — **ARGUED, open.** For other absorber families first identify a repeated slot divisor and a trail matrix with useful rank.
