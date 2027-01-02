---
name: Two-ended geometric charges for surviving columns
does: Bound the height of a nested deletion process by coverage of one surviving column, with an optimal local charge ratio.
use_when: Uncovered sites beside covered sites must survive and deletion changes nearest neighbors.
kind: bound
field: Online interval graph coloring
status: proved
checked: I checked the run recurrence, replacement sign, and the geometric dual witness for nearest neighbors.
source: https://arxiv.org/pdf/2612.35875v1 Construction 4.1, Theorems 5.1 and 6.1, Lemmas 5.3–5.4, pp. 6–11
found: 2026-12-26
---

## Statement

**PROVED.** Take finitely many ordered columns with binary coverage in rows \(1,\ldots,m\), \(m\ge1\). Begin with the columns covered at row one, credits zero. Before each update mark surviving columns C if covered, S if uncovered but adjacent in surviving order to C, Q otherwise. Fix \(0<q<1\). Add 1 for C, zero for S. At a Q with \(a,b\) other Qs to its left and right in its maximal run subtract
\[
 c(a,b)=\frac q{1-q}(1-q^{a+1})(1-q^{b+1}).
\]
Delete all columns whose proposed credits are negative simultaneously. If any survive at row \(m\), and no column has more than \(w\) covered rows, then
\[
 m\le1+K(q)(w-1),\qquad K(q)=\frac{1+1/q}{1-q}.
\]
The optimum \(q=\sqrt2-1\) gives \(3+2\sqrt2\). For a nonempty interval graph in a Grundy coloring (proper, each vertex sees every lower color), take columns sampling all intervals and intersections, rows the colors, and \(w\) the clique number. A survivor exists. Indeed an interval of color at least \(i\) and an intersecting interval of color \(i\), possibly itself, each contain a previous survivor by induction. Their nearest such choices coincide or are neighbors since their union is an interval.

## Why it works

**CHECKED.** Use potential \(\nu\) times own credit minus both neighboring credits with \(\nu=q+q^{-1}\), missing neighbors zero. Deleting a negative proposed neighbor can only decrease the actual potential. The cost is zero one step beyond either end and
\[
 \nu c(a,b)-c(a-1,b+1)-c(a+1,b-1)=(1-q)(1+q^{a+b+2}).
\]
Thus Q loses at least \(1-q\) in potential. An S receives a neighbor charge of one, offset by at most \(q\) at a run end. A C increases by at most \(\nu\). Telescope for a final maximum-credit column whose potential is nonnegative.

**PROVED · obstruction.** For any rates \(r\) nonnegative on C,S and nonpositive on Q satisfying \(\nu r_i-r_{i-1}-r_{i+1}\le\lambda1_C-\theta\) on all such rows, \(\theta>0,\ \nu>2\), write \(\nu=q+1/q\). Test \(Q^N S C S Q^N\), center indexed 0. Use weights \(w_0=1,\ w_{\pm1}=\nu/2,\ w_{\pm j}=(\nu/2)(q^{j-1}-q^N)\) for \(2\le j\le N+1\). The adjoint coefficients have the required signs by the same recurrence. Summing yields \(\lambda/\theta\ge\sum w_j\to K(q)\).

## Limits

**ARGUED.** The obstruction limits this certificate family. It gives no matching graph lower bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct fit. In a branching block graph replacing a deleted neighbor can change the number of potential terms. Test a three-branch vertex before extending the line rule.
- **ARGUED · Trotter's First-Fit ratio conjecture (2026-12-26).** The target ratio five mentioned in §7 needs information beyond these local status rows. The single-center dual test already excludes this family.
