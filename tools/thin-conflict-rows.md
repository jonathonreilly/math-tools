---
name: "Thinning conflict rows by directed mass budgets"
does: "Reduce linear inequalities in weighted transversal counts to matching polynomials on paths and cycles."
use_when: "Every label conflicts into just one other row although a row can touch many rows."
kind: comparison
field: "Extremal combinatorics"
status: proved
checked: "CHECKED by Codex. Checked the affine move, feasibility of the old point and persistence of prior sparsity."
source: "https://hexagonmath.org/2612.07419v1 §4, Lemmas 4.2–4.3 and Theorem 4.1"
found: 2026-12-28
---

## Statement

**PROVED.** Take finitely many finite rows of nonnegative label masses summing to 2 per row. Conflicts are symmetric between rows. Every label's partners lie in at most one other row and have total mass at most 1. Let \(Z(A)\) sum products of masses of conflict-free choices of one label per row of \(A\). Define
\[
 \mu_A(e)=\sum_{M}(-1)^{|M|}2^{|A|-2|M|}\prod_{ij\in M} e_{ij}
\]
over matchings on \(A\). If \(\sum_A c_A\mu_A(e)\ge b\) holds for all symmetric, nonnegative, zero-diagonal arrays with row sums at most 2 and at most two nonzeros per row, then \(\sum_A c_A Z(A)\ge b\) for every system above. Coefficients are arbitrary real numbers.

## Why it works

**CHECKED.** Inclusion-exclusion retains only matchings, with \(e_{ij}\) the sum of conflicting mass products. Let \(x_{ij}\) be mass in row \(i\) with partners in \(j\). Then \(\sum_j x_{ij}\le2\), \(e_{ij}\le\min(x_{ij},x_{ji},x_{ij}x_{ji})\). Fix a row \(i\). For \(x_{ji}>0\) put \(u_j=\min(1,x_{ji})\), \(T_j=\max(1,x_{ji})\). Set both zero otherwise. Replace \(x_{ij}=y_j,\ e_{ij}=e_{ji}=u_j y_j\) subject to \(0\le y_j\le T_j,\ \sum y_j\le2\). The old array is attainable by \(y_j=e_{ij}/u_j\) or zero. Minimize the affine objective at a vertex. All but one coordinate are at bounds, and each positive cap is at least 1, so at most two are positive. Later moves leave this directed row unchanged.

## Limits

For the nonlinear target \(\sum 1/Z_{-i}\le1\) use all linear tests \(\sum q_i^2 Z_{-i}\ge(\sum q_i)^2,\ q_i\ge0\), with \(-i\) meaning deletion. Singleton tests give positivity and \(q_i=1/Z_{-i}\) recovers the target. The paper's unrestricted pair of conjectures is open there. Two simultaneous conflict partners in distinct rows break the matching expansion.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** A plaquette can conflict through several links. That immediately fails the one-partner test. No direct use.

- **Sharp transversal count (2026-12-28)** Open beyond the hypotheses. Test any proposed extension on a three-row star where the center label has partners on both leaves. The intersection term is missing from the matching formula.
