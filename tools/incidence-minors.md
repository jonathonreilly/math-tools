---
name: Determinant orders from joint incidence
does: A joint base and transverse vanishing condition forces high divisibility of every maximal minor when the rank occupies a positive fraction of a symmetric power.
use_when: A section can spend vanishing in transverse variables, but too few monomials can pay the whole cost.
kind: counting
field: Valuation theory and complex geometry
status: proved
checked: CHECKED by Codex for the exact finite rank cost, its extremizer and the rank-fraction argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L974-L1056 (A pole along the incidence) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L1095-L1311 (Determinant vanishing and cancellation) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L1340-L1427 (Cancellation on the axis)
found: 2026-12-26
---

## Statement

**PROVED, with the finite minimum made explicit here.** Let \(R\) be a discrete valuation ring with uniformizer \(u\), \(a,b\ge1\), and take \(r\) linearly independent homogeneous degree-\(m\) polynomials over its fraction field, all with coefficients in \(R\). Use \(a\) internal variables \(H\) and \(b\) transverse variables \(Y\). After setting \(H_1=1\), require order at least \(k\ge0\) in \((u,Y)\) at its generic point, for every polynomial. Use integers \(k,m\). Form the coefficient matrix with these polynomials as columns.

**CHECKED.** Every full column minor has \(u\)-order at least the sum of the \(r\) smallest entries of this multiset, a sharp guarantee:
\[
 (k-\ell)_+\quad\text{repeated}\quad
 \binom{\ell+b-1}{b-1}\binom{m-\ell+a-1}{a-1}
 \quad(0\le\ell\le m).
\]
**PROVED.** For the source split \(a=n,\ b=n+1\), if \(r\ge\lambda\binom{m+2n}{2n}\) with fixed \(0<\lambda\le1\), choose \(0<\delta<1\) with \(\binom{2n}n\delta^n<\lambda/2\). If \(k\ge(1-\delta/2)m\), all these orders are at least \(\delta mr/4\) for large \(m\).

## Why it works

**PROVED.** Group the coefficients by \(Y^\gamma\). At the generic centre, a nonzero first reduction of a polynomial in the remaining \(H\)'s stays nonzero in the residue function field. Distinct transverse monomials are independent in the associated graded ring. Thus row \((\alpha,\gamma)\) is divisible by \(u^{(k-|\gamma|)_+}\). Factor these powers from the rows of any minor. For the stated split the number of rows with \(\ell>(1-\delta)m\) is at most \(\binom{m+n}n\binom{\lceil\delta m\rceil+n}n\) by summing over internal degree. Eventually at least half the rows used by a minor cost \(\delta m/2\) each.

**CHECKED.** Choose the cheapest distinct monomials multiplied by exactly their required powers of \(u\). A diagonal minor attains the finite sum.

## Limits

**PROVED.** The paper first gets a rank fraction by [fibre mass](fibre-mass.md). In joint coordinates on two blowups an incidence pole \(b_V\ge s-C\) gives \(k=\lceil jb_V\rceil,\ m=js\). Take \(s\) large before \(j\to\infty\). Dividing out the common order increases the determinant line by that effective divisor. The resulting upper slope and lower positivity inequalities on a projective-bundle section contain the same unknown determinant with opposite signs. Their sum contradicts a [point pole bound](point-pole.md).

**CHECKED.** If \(r=1\) and \(k=m\), the polynomial \(Y_1^m\) costs zero. Order at a single internal point also fails to control all coefficients. I did not verify the global slope inputs or all the changes of analytic model.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use seen. Exact determinant order in a parameter gives no upper bound on coefficients at a fixed coupling. Even a very small full determinant permits two equal large singular values and a tiny third.
- **ARGUED · Nagata's conjecture (2026-12-26).** Test a degeneration of point conditions onto a common centre. The test fails if the transverse rows alone accommodate the surviving rank. Open for a useful degeneration.
