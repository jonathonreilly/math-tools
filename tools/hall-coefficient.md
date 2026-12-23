---
name: Hall slack for surviving capped monomials
does: Save one unit of Hall capacity or all singleton surcharges in a signed product of linear forms.
use_when: Support counts almost suffice for a bounded exponent witness but coefficients may cancel.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: Codex checked the tight-set intersection, prime cancellation, protected-row argument and one saved unit example.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000214-list-1-2-3-conjecture/list-1-2-3-conjecture.pdf (§§4–5, pp. 8–13, Theorem 4.1 and Corollary 4.2)
found: 2026-12-22
---

## Statement

**PROVED.** Over a characteristic-zero field take nonzero homogeneous linear forms \(\ell_j=\sum_i A_{ji}y_i\), integers \(t_j\ge1,\ c_i\ge0\). Write \(N(J)\) for the variables occurring in the rows \(J\), and \(c(U),t(J)\) for sums. Then \(\prod_j\ell_j^{t_j}\) has a nonzero coefficient with exponent vector at most \(c\) if **either** of these holds for every nonempty \(J\).
- \(c(N(J))\ge t(J)+|J|-1\).
- \(c(N(J))\ge t(J)+\#\{j\in J:|N(\{j\})|>1\}\).

The previous [Wu–Yang entry](https://arxiv.org/html/2612.29378v1) used \(t(J)+|J|\). More generally if \(b_j\ge1\) are integers and \(c(N(J))\ge b(J)\), there are equally sized column and row sets \(I,J\) with \(\det A[J,I]\ne0\) and a surviving capped monomial in
\[
 y^I\prod_j\ell_j^{b_j-1_{j\in J}},\qquad y^I=\prod_{i\in I}y_i .
\]
One prescribed row can be kept out of \(J\). For a square matrix with a nonzero generalized diagonal and unit capacities and demands, the complementary minor thus has nonzero permanent. Empty minors count as 1.

## Why it works

**PROVED.** Use reciprocal products of bases of the arrangement of variables and forms. Raising a form exponent via twisted differentiation creates possible denominators indexed by flats. To avoid each vanishing factor individually, order exponent moves differently. If a flat has excess demand, Hall gives a nonzero entry from a row inside to a positive-capacity column outside. Swap that basis element first. Independence over the differential operators follows by iterated residues and integration by parts.

**CHECKED.** In the minimum-denominator expansion with denominator \(D\), compare coefficients with the expansion avoiding one prime \(P\mid D\). The equality \(D' a_i=D a'_i\) and \(P\nmid D'\) force \(P\mid a_i\) for every coefficient. Cancellation contradicts minimality. Specializing the parameters to zero then forces an all-negative Laurent monomial. To protect a row, differentiate a basis fraction missing that factor along the common kernel of the other basis forms. If every choice avoiding the row had a nonnegative exponent somewhere in each monomial, the derivative identity would force this for the remaining choices too.

For the first criterion the slack \(c(N(J))-t(J)-|J|\) is submodular. Sets attaining \(-1\) have a common row by intersection closure. Give that row demand \(t_j\) and protect it, and all others \(t_j+1\). For a one-variable row removed by the determinant the matched variable factor restores it. A divisor of a product surviving in the capped quotient also survives.

## Limits

These are alternative sufficient criteria. The savings cannot simply be added. Characteristic zero matters for the derivative and residue steps. I did not reconstruct the full arrangement-module generation proof. One form \(x+y\) with caps \((1,0)\) and exponent one already distinguishes the first bound from the previous entry.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, failed as a Haar witness.** A nonzero fundamental matrix entry changes sign under the central element and integrates to zero. The improved count does not fix this or give a quantitative lower bound.
- **List total weighting (2026-12-22), ARGUED, open direction.** Charge incidences to variable capacities before expansion. A tight deficient subsystem with slack below \(-1\) kills the first test. The source applies the criterion to list edge weights.
