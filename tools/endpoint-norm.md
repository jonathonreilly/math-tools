---
name: Factoring two hidden endpoints through a symmetric transfer
does: Recover an unordered pair of rooted trees using only even and odd endpoint data through a known middle.
use_when: A path has a reversal-symmetric interior and observations merge the two assignments in each parity.
kind: algebraic
field: Tree reconstruction
status: proved
checked: Codex checked the norm identity, irreducibility and recovery of the state ratio by hand.
source: https://doi.org/10.5281/zenodo.25653635 (§2 and Lemma 3, pp. 2–3)
found: 2026-12-26
---

## Statement

PROVED. Join the roots of a sequence of finite rooted trees in a path. The two end trees \(A,B\) are unknown. The internal sequence is known and palindromic up to rooted isomorphism, possibly empty. Sum weights \(z^{|W|}y^{e(W)}a^{|\partial W|}\) over all vertex subsets \(W\), where \(e(W)\) counts edges internal to \(W\) and the boundary counts edges crossing out. The two sums \(E,O\) for equal and unequal membership of the two end roots determine \(\{A,B\}\). If exactly those roots have even degree, parity is \(|W|-|\partial W|\bmod 2\).

## Why it works

CHECKED. For each rooted tree \(R\) use \(R_i\) for its state-restricted sums, root in state \(i\). The known transfer includes path edges and interior weights only. Denote its diagonal by \(D_0,D_1\), common off-diagonal by \(G\ne0\). Then \(E=D_0A_0B_0+D_1A_1B_1,\ O/G=A_1B_0+A_0B_1\).
\[
 E^2-D_0D_1(O/G)^2=N_A N_B,\qquad N_R=D_0R_0^2-D_1R_1^2.
\]
For interior size \(s\) put \(h=s+2|R|\). At \(a=0\) the norm specializes to \(1-z^hy^{h-1}\), irreducible by coprime exponents. Its degree in \(z\) survives and its constant term is one, so a factor cannot disappear. For equal norms of \(R,R'\), the norm divides \(D_0(R_0R'_1-R_1R'_0)(R_0R'_1+R_1R'_0)\). Each factor has lower \(z\)-degree, so the difference vanishes.

PROVED. At \(y=1\) the ratio is \(z\prod_J(J_1+aJ_0)/(J_0+aJ_1)\) over child trees. Numerators are monic Eisenstein at \(a\). Denominators are their reciprocals by complementation, with different constant-to-leading ratios. Factor and pair them, solve the two linear equations with determinant up to sign \(1-a^2\), and recurse.

## Limits

ARGUED. Keep \(y\) until after recovering the norms. A nonsymmetric middle need not have equal off-diagonal entries. The parity trick supplies no unknown interior.

## Tried on

- Stanley's tree reconstruction question (2026-12-26). PROVED use with a single internal tree. The unresolved step for general longer paths is obtaining the appropriate marked data and interior.
- Yang–Mills (2026-12-26). ARGUED. Even and odd twist data suggest a test, but a two-state transfer discards multiplicity spaces. Already two copies of the same center character defeat that compression. Failed as a full spectral reconstruction.
