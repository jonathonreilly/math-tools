---
name: Locating a support edge by doubling finite-volume moments
does: Turns exponentially accurate moment approximations with a polynomial atom floor into uniform lower mass at a moving support edge.
use_when: Tiny outlying eigenvalues or zeros could vanish under weak convergence, but finite boxes count them with multiplicity.
kind: decay-and-gaps
field: Statistical mechanics and moment problems
status: proved
checked: Codex checked the doubling, infinite product and edge argument by hand. The Ising mixing estimates are imported. The polynomial refinement is separate.
source: https://doi.org/10.5281/zenodo.25649138 §4.1, Lemma 4.1, pp. 6–7
found: 2026-12-26
---

## Statement

**PROVED** in dimension \(d=3\) in the paper's setting. **CHECKED** in this abstract form. For a family of positive measures \(\rho\) on \([0,1]\) write \(M_j=\int v^j\,d\rho,\ b=\max\operatorname{supp}\rho\). Uniformly assume \(M_0\le B,\ M_1\ge m>0\). For every integer \(L\ge L_0\) let \(\rho_L\) be finite positive atomic measures on the same interval with finite support, each atom at \(v>0\) of weight at least \(h v L^{-d}\). Suppose
\[
 |M_{j,L}-M_j|\le A C^j e^{-cL}\quad(j\ge0)
\]
with fixed \(h,c,d,A>0,\ C\ge1\). Then uniformly for \(j\ge1\)
\[
 M_{2j}\le K j^d M_j^2,\qquad M_j\ge (2^d K)^{-1}j^{-d} b^j .
\]
For small \(\delta>0\) the mass of \([b-\delta,b]\) is at least \(c_1(\delta/\log(2/\delta))^d\). Weak convergence within the family forces convergence of the right edges to the limiting edge. In particular a uniform bound on \(\int(1-v)^{-p}d\rho\) with \(p>d\) implies \(b\le1-\epsilon\) uniformly.

## Why it works

**CHECKED.** Put \(a=m/(2B)\). The mass on \([a,1]\) is at least \(m/2\), so \(M_j\ge(m/2)a^j\). The finite edge \(b_L\) stays above a positive constant by the same first-moment test for large \(L\). Its single atom pays for \(b_L^j\le L^d M_{j,L}/(h b_L)\). Multiply by \(M_{j,L}\) to bound \(M_{2j,L}\). Take \(L=\lceil K_0 j\rceil\), large enough that the errors are at most \(M_j/2\) and \(M_j^2\) respectively. Iterate backwards from \(2^k j\) and take roots. The weights \(2^{-r-1}\) have sum one and mean index one, giving exactly the factor \(2^d K\). The limiting root is \(b\) by positive mass in each left neighborhood.

Divide the moment by \(b^j\). Below \(b-\delta\) the contribution is at most \(B e^{-j\delta}\). Choose \(j=\lceil H\log(2/\delta)/\delta\rceil\), \(H>d\). This proves the mass estimate. On any subsequence \(b\to b'\), closed intervals about \(b'\) retain that mass, and open intervals above \(b'\) have zero limiting mass. If \(b>1-\delta\), the inverse moment would bound the same mass by \(O(\delta^p)\).

**CITED** for the application. Write \(v=(1+y^2)^{-1}\) for a scaled Lee–Yang zero coordinate, and weight its counting measure by \(v\). One zero contributes \(v/L^3\). The paper gets the moment error from real-field mixing, analytic propagation inside a half-disc and Taylor extraction. No mixing theorem is reconstructed here.

**ARGUED · extension.** The separate [positive polynomial test](edge-filter.md) reaches the critical inverse moment of order \(d/2\) and supplies a sharpness example. It is a deduction from these hypotheses, beyond the paper.

## Limits

The approximation must hold at growing orders. Fixed-order convergence permits a vanishing outlier. A factor exponential in the cutoff in \(A\) invalidates uniformity. A local two-point spectral measure can assign arbitrarily little weight to a state. Counting zeros and measuring overlaps are different operations.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open.** Test a vacuum-subtracted counting measure on \(v=e^{-tE}\), \(t\) fixed physically, with a damping weight \(v\). Before using an inverse moment, test bounded total mass and a uniform atom floor in boxes of physical size \(L\), then compare moments at \(L\asymp j\). A trace growing exponentially in spatial volume, or a proof of exponential box accuracy already requiring the gap, kills that version. No such Wilson comparison is established. A massless spectrum reaching one must fail at least one hypothesis of the inverse-moment test.
- **ARGUED · Lee–Yang edge critical exponents (2026-12-26), open.** Test the polynomial lower bound in edge-filter.md against proposed power laws for the integrated density in the scaling limit. It constrains the exponent and does not determine it.
